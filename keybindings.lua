local api = require('api')
local state = require('state')
local colors = require('colors')

local ALL_MODES = {
  'tool',
  'color',
  'shape',
  'linestyle',
  'page',
  'file',
  'navigation',
  'visual',
  'resize',
}

local function changeMode(mode, stickyValue)
  state.currentMode = mode
  if stickyValue ~= nil then
    state.sticky = stickyValue
  end
  local display = state.currentMode
  if state.sticky then
    display = display .. ' (sticky)'
  end
  api.setPlaceholderValue('vi-mode', display)
end

local function cleanShape()
  api.ruler(false)
  api.arrow(false)
  api.rectangle(false)
  api.ellipse(false)
  api.spline(false)
  api.fill(false)
end

--------------------
-- KEYBINDINGS:   --
--------------------
local keybindings = {
  -- Tools
  pen = {
    description = 'Pen',
    buttons = { 'w' },
    modes = { 'tool' },
    call = function()
      cleanShape()
      api.pen()
    end,
  },
  eraser = {
    description = 'Eraser',
    buttons = { 'e' },
    modes = { 'tool' },
    call = api.eraser,
  },
  highlighter = {
    description = 'Highlighter',
    buttons = { 'f' },
    modes = { 'tool' },
    call = api.highlighter,
  },
  hand = {
    description = 'Hand',
    buttons = { '<Shift>d' },
    modes = { 'tool' },
    call = api.hand,
  },
  selection = {
    description = 'Selection',
    buttons = { 's' },
    modes = { 'tool' },
    call = api.selectRegion,
  },
  tex = {
    description = 'Tex',
    buttons = { 'i' },
    modes = { 'tool' },
    call = api.tex,
  },
  text = {
    description = 'Text',
    buttons = { '<Shift>t', '<Shift>i' },
    modes = { 'tool' },
    call = api.text,
  },
  delete = {
    description = 'Delete',
    buttons = { 'x' },
    modes = { 'tool' },
    call = api.delete,
  },

  -- History
  undo = {
    description = 'Undo',
    buttons = { 'd', 'u', 'z' },
    modes = { 'tool' },
    call = api.undo,
  },
  redo = {
    description = 'Redo',
    buttons = { 'r' },
    modes = { 'tool' },
    call = api.redo,
  },

  -- Mode Selection
  tool = {
    description = 'Tool mode',
    buttons = { 't' },
    modes = ALL_MODES,
    call = function()
      changeMode('tool', false)
    end,
  },
  color = {
    description = 'Color mode',
    buttons = { 'c' },
    modes = { 'tool' },
    call = function()
      changeMode('color')
    end,
  },
  stickyColor = {
    description = 'Sticky color mode',
    buttons = { '<Shift>c' },
    modes = { 'tool' },
    call = function()
      changeMode('color', true)
    end,
  },
  shape = {
    description = 'Shape mode',
    buttons = { 'a' },
    modes = { 'tool' },
    call = function()
      changeMode('shape')
    end,
  },
  stickyShape = {
    description = 'Sticky shape mode',
    buttons = { '<Shift>a' },
    modes = { 'tool' },
    call = function()
      changeMode('shape', true)
    end,
  },
  linestyle = {
    description = 'Linestyle mode',
    buttons = { 'q' },
    modes = { 'tool' },
    call = function()
      changeMode('linestyle')
    end,
  },
  stickyLinestyle = {
    description = 'Sticky linestyle mode',
    buttons = { '<Shift>q' },
    modes = { 'tool' },
    call = function()
      changeMode('linestyle', true)
    end,
  },
  page = {
    description = 'Page mode',
    buttons = { 'b', 'p' },
    modes = { 'tool' },
    call = function()
      changeMode('page')
    end,
  },
  stickyPage = {
    description = 'Sticky page mode',
    buttons = { '<Shift>b', '<Shift>p' },
    modes = { 'tool' },
    call = function()
      changeMode('page', true)
    end,
  },
  navigation = {
    description = 'Navigation mode',
    buttons = { 'g' },
    modes = { 'tool' },
    call = function()
      changeMode('navigation')
    end,
  },
  stickyNavigation = {
    description = 'Sticky navigation mode',
    buttons = { '<Shift>g' },
    modes = { 'tool' },
    call = function()
      changeMode('navigation', true)
    end,
  },
  file = {
    description = 'File mode',
    buttons = { 'y' },
    modes = { 'tool' },
    call = function()
      changeMode('file')
    end,
  },
  stickyFile = {
    description = 'Sticky file mode',
    buttons = { '<Shift>y' },
    modes = { 'tool' },
    call = function()
      changeMode('file', true)
    end,
  },
  visual = {
    description = 'Visual mode',
    buttons = { 'v' },
    modes = { 'tool' },
    call = function()
      changeMode('visual')
    end,
  },
  stickyVisual = {
    description = 'Sticky visual mode',
    buttons = { '<Shift>v' },
    modes = { 'tool' },
    call = function()
      changeMode('visual', true)
    end,
  },
  resize = {
    description = 'Resize mode',
    buttons = { '<Shift>F' },
    modes = { 'tool' },
    call = function()
      changeMode('resize')
    end,
  },

  -- Various tool mode commands
  newAfterTool = {
    description = 'NewAfter',
    buttons = { 'n' },
    modes = { 'tool' },
    call = api.newAfter,
  },
  annotatePDFTool = {
    description = 'Annotate PDF',
    buttons = { 'o' },
    modes = { 'tool' },
    call = api.annotatePDF,
  },
  zoomIn = {
    description = 'Zoom in',
    buttons = { 'greater', 'plus' },
    modes = { 'tool' },
    call = api.zoomIn,
  },
  zoomOut = {
    description = 'Zoom out',
    buttons = { 'minus', 'less' },
    modes = { 'tool' },
    call = api.zoomOut,
  },

  -- Thickness
  veryFine = {
    description = 'Very Fine',
    buttons = { 'a' },
    modes = { 'resize' },
    call = api.veryFine,
  },
  fine = {
    description = 'Fine',
    buttons = { 's' },
    modes = { 'resize' },
    call = api.fine,
  },
  medium = {
    description = 'Medium',
    buttons = { 'd' },
    modes = { 'resize' },
    call = api.medium,
  },
  thick = {
    description = 'Thick',
    buttons = { 'f' },
    modes = { 'resize' },
    call = api.thick,
  },
  veryThick = {
    description = 'Very thick',
    buttons = { 'g' },
    modes = { 'resize' },
    call = api.veryThick,
  },
  -- Colors
  black = {
    description = 'Black',
    buttons = { 'x' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.black)
    end,
  },
  white = {
    description = 'White',
    buttons = { 'w' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.white)
    end,
  },
  pink = {
    description = 'Pink',
    buttons = { 'q' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.pink)
    end,
  },
  red = {
    description = 'Red',
    buttons = { 'r' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.red)
    end,
  },
  orange = {
    description = 'Orange',
    buttons = { 'o' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.orange)
    end,
  },
  yellow = {
    description = 'Yellow',
    buttons = { 'y' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.yellow)
    end,
  },
  green = {
    description = 'Green',
    buttons = { 'g' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.green)
    end,
  },
  cyan = {
    description = 'Cyan',
    buttons = { 'c' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.cyan)
    end,
  },
  blue = {
    description = 'Blue',
    buttons = { 'b' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.blue)
    end,
  },
  purple = {
    description = 'Purple',
    buttons = { 'p', 'a' },
    modes = { 'color' },
    call = function()
      api.changeToolColor(colors.purple)
    end,
  },

  -- Shapes
  ruler = {
    description = 'Ruler',
    buttons = { 's' },
    modes = { 'shape' },
    call = api.ruler,
  },
  arrow = {
    description = 'Arrow',
    buttons = { 'a' },
    modes = { 'shape' },
    call = api.arrow,
  },
  rectangle = {
    description = 'Rectangle',
    buttons = { 'r', 'c' },
    modes = { 'shape' },
    call = api.rectangle,
  },
  ellipse = {
    description = 'Ellipse',
    buttons = { 'e' },
    modes = { 'shape' },
    call = api.ellipse,
  },
  spline = {
    description = 'Spline',
    buttons = { 'b' },
    modes = { 'shape' },
    call = api.spline,
  },
  fill = {
    description = 'Fill',
    buttons = { 'f' },
    modes = { 'shape' },
    call = api.fill,
  },
  -- Linestyles
  plain = {
    description = 'Plain',
    buttons = { 'a', 'i', 'p' },
    modes = { 'linestyle' },
    call = api.plain,
  },
  dashed = {
    description = 'Dashed',
    buttons = { 's' },
    modes = { 'linestyle' },
    call = api.dashed,
  },
  dotted = {
    description = 'Dotted',
    buttons = { 'd' },
    modes = { 'linestyle' },
    call = api.dotted,
  },
  dashDotted = {
    description = 'DashDotted',
    buttons = { 'f' },
    modes = { 'linestyle' },
    call = api.dashDotted,
  },

  -- Page
  copyPage = {
    description = 'copyPage',
    buttons = { 'c' },
    modes = { 'page' },
    call = api.copyPage,
  },
  deletePage = {
    description = 'DeletePage',
    buttons = { 'd' },
    modes = { 'page' },
    call = function()
      api.openDialog(
        'Do you really want to delete this page?',
        { [1] = 'Yes', [2] = 'No' },
        function(button)
          if button == 1 then
            api.deletePage()
          end
        end,
        false
      )
    end,
  },
  moveUp = {
    description = 'Move Up',
    buttons = { 'w' },
    modes = { 'page' },
    call = api.moveUp,
  },
  moveDown = {
    description = 'Move Down',
    buttons = { 's' },
    modes = { 'page' },
    call = api.moveDown,
  },
  newBefore = {
    description = 'New Before',
    buttons = { '<Shift>a' },
    modes = { 'page' },
    call = api.newBefore,
  },
  newAfter = {
    description = 'New After',
    buttons = { 'a' },
    modes = { 'page' },
    call = api.newAfter,
  },
  deleteLayer = {
    description = 'Delete Layer',
    buttons = { 'x' },
    modes = { 'page' },
    call = function()
      api.openDialog(
        'Do you really want to delete this layer?',
        { [1] = 'Yes', [2] = 'No' },
        function(button)
          if button == 1 then
            api.deleteLayer()
          end
        end,
        false
      )
    end,
  },
  newLayer = {
    description = 'NewLayer',
    buttons = { 'y' },
    modes = { 'page' },
    call = api.newLayer,
  },
  ruledBG = {
    description = 'Ruled background',
    buttons = { 'f' },
    modes = { 'page' },
    call = api.ruledBG,
  },
  graphBG = {
    description = 'Graph background',
    buttons = { 'g' },
    modes = { 'page' },
    call = api.graphBG,
  },
  isoGraphBG = {
    description = 'Isometric graph background',
    buttons = { 'r' },
    modes = { 'page' },
    call = api.isometricGraphBG,
  },
  dottedGraphBG = {
    description = 'Dotted background',
    buttons = { 'v' },
    modes = { 'page' },
    call = api.dottedGraphBG,
  },
  isodottedGraphBG = {
    description = 'Isometric dotted background',
    buttons = { 'b' },
    modes = { 'page' },
    call = api.isometricDottedGraphBG,
  },
  plainBG = {
    description = 'Plain background',
    buttons = { 'n' },
    modes = { 'page' },
    call = api.plainBG,
  },

  -- Navigation
  goToLastPage = {
    description = 'Go to last page',
    buttons = { '<Shift>g', 'e' },
    modes = { 'navigation' },
    call = function()
      state.lastPage = api.currentPage()
      api.goToLastPage()
    end,
  },
  goToFirstPage = {
    description = 'Go to first page',
    buttons = { 'g' },
    modes = { 'navigation' },
    call = function()
      state.lastPage = api.currentPage()
      api.goToFirstPage()
    end,
  },
  goToTop = {
    description = 'Go to top',
    buttons = { '<Shift>b' },
    modes = { 'navigation' },
    call = api.goToTop,
  },
  goToBottom = {
    description = 'Go to bottom',
    buttons = { 'b' },
    modes = { 'navigation' },
    call = api.goToBottom,
  },
  scrollPageDown = {
    description = 'Scroll page down',
    buttons = { 's' },
    modes = { 'navigation' },
    call = api.scrollPageDown,
  },
  scrollPageUp = {
    description = 'Scroll page up',
    buttons = { 'w' },
    modes = { 'navigation' },
    call = api.scrollPageUp,
  },
  goBack = {
    description = 'Go back to last visited page',
    buttons = { 'a' },
    modes = { 'navigation' },
    call = function()
      local cur = api.currentPage()
      api.goToPage(state.lastPage)
      state.lastPage = cur
    end,
  },
  layerUp = {
    description = 'Layer up',
    buttons = { 'y' },
    modes = { 'navigation' },
    call = api.layerUp,
  },
  layerDown = {
    description = 'Layer Down',
    buttons = { 'x' },
    modes = { 'navigation' },
    call = api.layerDown,
  },

  -- Files
  annotatePDF = {
    description = 'Annotate PDF',
    buttons = { 'a', 'o' },
    modes = { 'file' },
    call = api.annotatePDF,
  },
  exportAsPDF = {
    description = 'Export as PDF',
    buttons = { 'e' },
    modes = { 'file' },
    call = api.exportAsPDF,
  },
  save = {
    description = 'Save file',
    buttons = { 's', 'w' },
    modes = { 'file' },
    call = api.save,
  },
  saveAs = {
    description = 'Save file as ...',
    buttons = { '<Shift>s', '<Shift>w' },
    modes = { 'file' },
    call = api.saveAs,
  },
  open = {
    description = 'Open file',
    buttons = { 'f' },
    modes = { 'file' },
    call = api.open,
  },

  -- Visual
  lasso = {
    description = 'Select Region',
    buttons = { 's' },
    modes = { 'visual' },
    call = api.selectRegion,
  },
  selectRectangle = {
    description = 'Select Rectangle',
    buttons = { 'a', 'r' },
    modes = { 'visual' },
    call = api.selectRectangle,
  },
  selectObject = {
    description = 'Select Object',
    buttons = { 'f', 'g' },
    modes = { 'visual' },
    call = api.selectObject,
  },
}

return {
  bindings = keybindings,
  ALL_MODES = ALL_MODES,
  changeMode = changeMode,
}
