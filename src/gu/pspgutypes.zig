pub const GuPixelFormat = enum(u24) {
    Psm5650 = 0,
    Psm5551 = 1,
    Psm4444 = 2,
    Psm8888 = 3,
    PsmT4 = 4,
    PsmT8 = 5,
    PsmT16 = 6,
    PsmT32 = 7,
    PsmDxt1 = 8,
    PsmDxt3 = 9,
    PsmDxt5 = 10,
    // High-order bit extension
    PsmDxt1Ext = 8 + 256,
    PsmDxt3Ext = 9 + 256,
    PsmDxt5Ext = 10 + 256,
};

pub const GuPrimitive = enum(u24) {
    Points = 0,
    Lines = 1,
    LineStrip = 2,
    Triangles = 3,
    TriangleStrip = 4,
    TriangleFan = 5,
    Sprites = 6,
};

pub const GuClutMode = enum(u24) {
    Single = 0,
    Multiple = 1,
};

pub const GuTextureDataLayout = enum(u1) {
    Linear = 0,
    Swizzled = 1,
};

pub const PatchPrimitive = enum(c_int) {
    Points = 0,
    LineStrip = 2,
    TriangleStrip = 4,
};

pub const GuState = enum(u8) {
    AlphaTest = 0,
    DepthTest = 1,
    ScissorTest = 2,
    StencilTest = 3,
    Blend = 4,
    CullFace = 5,
    Dither = 6,
    Fog = 7,
    ClipPlanes = 8,
    Texture2D = 9,
    Lighting = 10,
    Light0 = 11,
    Light1 = 12,
    Light2 = 13,
    Light3 = 14,
    LineSmooth = 15,
    PatchCullFace = 16,
    ColorTest = 17,
    ColorLogicOp = 18,
    FaceNormalReverse = 19,
    PatchFace = 20,
    Fragment2X = 21,
};

pub const MatrixMode = enum(c_int) {
    Projection = 0,
    View = 1,
    Model = 2,
    Texture = 3,
};

pub const SplineMode = enum(c_int) {
    FillFill = 0,
    OpenFill = 1,
    FillOpen = 2,
    OpenOpen = 3,
};

pub const ShadeModel = enum(u24) {
    Flat = 0,
    Smooth = 1,
};

pub const GuLogicalOperation = enum(c_int) {
    Clear = 0,
    And = 1,
    AndReverse = 2,
    Copy = 3,
    AndInverted = 4,
    Noop = 5,
    Xor = 6,
    Or = 7,
    Nor = 8,
    Equiv = 9,
    Inverted = 10,
    OrReverse = 11,
    CopyInverted = 12,
    OrInverted = 13,
    Nand = 14,
    Set = 15,
};

pub const TextureFilter = enum(u24) {
    Nearest = 0,
    Linear = 1,
    NearestMipmapNearest = 4,
    LinearMipmapNearest = 5,
    NearestMipmapLinear = 6,
    LinearMipmapLinear = 7,
};

pub const TextureMapMode = enum(c_int) {
    Coords = 0,
    Matrix = 1,
    EnvironmentMap = 2,
};

pub const TextureLevelMode = enum(c_int) {
    Auto = 0,
    Const = 1,
    Slope = 2,
};

pub const TextureProjectionMapMode = enum(c_int) {
    Position = 0,
    Uv = 1,
    NormalizedNormal = 2,
    Normal = 3,
};

pub const GuTexWrapMode = enum(c_int) {
    Repeat = 0,
    Clamp = 1,
};

pub const FrontFaceDirection = enum(c_int) {
    Clockwise = 0,
    CounterClockwise = 1,
};

pub const AlphaFunc = enum(c_int) {
    Never = 0,
    Always,
    Equal,
    NotEqual,
    Less,
    LessOrEqual,
    Greater,
    GreaterOrEqual,
};

pub const StencilFunc = enum(c_int) {
    Never = 0,
    Always,
    Equal,
    NotEqual,
    Less,
    LessOrEqual,
    Greater,
    GreaterOrEqual,
};

pub const ColorFunc = enum(c_int) {
    Never = 0,
    Always,
    Equal,
    NotEqual,
};

pub const DepthFunc = enum(u24) {
    Never = 0,
    Always,
    Equal,
    NotEqual,
    Less,
    LessOrEqual,
    Greater,
    GreaterOrEqual,
};

pub const TextureEffect = enum(u24) {
    Modulate = 0,
    Decal = 1,
    Blend = 2,
    Replace = 3,
    Add = 4,
};

pub const TextureColorComponent = enum(u24) {
    Rgb = 0,
    Rgba = 1,
};

pub const MipmapLevel = enum(c_int) {
    None = 0,
    Level1,
    Level2,
    Level3,
    Level4,
    Level5,
    Level6,
    Level7,
};

pub const BlendOp = enum(u4) {
    Add = 0,
    Subtract = 1,
    ReverseSubtract = 2,
    Min = 3,
    Max = 4,
    Abs = 5,
};

pub const BlendFactor = enum(u4) {
    OtherColor = 0,
    OneMinusOtherColor = 1,
    SrcAlpha = 2,
    OneMinusSrcAlpha = 3,
    DstAlpha = 4,
    OneMinusDstAlpha = 5,
    DoubleSrcAlpha = 6,
    OneMinus_DoubleSrcAlpha = 7,
    DoubleDstAlpha = 8,
    OneMinusDoubleDstAlpha = 9,
    FixedValue = 10, // Specificy the constant in the dedicated sceGuBlendFunc argument
    // Note: behavior of 11-15 blend factors is identical to GU_FIX
};

pub const StencilOperation = enum(c_int) {
    Keep = 0,
    Zero = 1,
    Replace = 2,
    Invert = 3,
    Incr = 4,
    Decr = 5,
};

pub const LightMode = enum(c_int) {
    SingleColor = 0,
    SeparateSpecularColor = 1,
};

pub const GuLightType = enum(u2) {
    Directional = 0,
    Pointlight = 1,
    Spotlight = 2,
};

pub const GuContextType = enum(u32) {
    Direct = 0,
    Call = 1,
    Send = 2,
};

pub const GuQueueMode = enum(c_int) {
    Tail = 0,
    Head = 1,
};

pub const GuSyncMode = enum(c_int) {
    Finish = 0,
    Signal = 1,
    Done = 2,
    List = 3,
    Send = 4,
};

pub const GuCallbackId = enum(c_int) {
    Signal = 1,
    Finish = 4,
};

pub const GuSignalBehavior = enum(c_int) {
    Suspend = 1,
    Continue = 2,
};

pub const GuClearFlags = bitpack struct(u3) {
    color: bool = false,
    stencil: bool = false,
    depth: bool = false,
};

pub const GuLightBitFlags = enum(c_int) {
    Ambient = 1,
    Diffuse = 2,
    AmbientDiffuse = 3,
    Specular = 4,
    DiffuseSpecular = 6,
};

pub const VertexType = bitpack struct(u24) {
    uv: enum(u2) {
        None = 0,
        Texture8Bit = 1,
        Texture16Bit = 2,
        Texture32Bitf = 3,
    } = .None,
    color: enum(u3) {
        None = 0,
        Color5650 = 4,
        Color5551 = 5,
        Color4444 = 6,
        Color8888 = 7,
    } = .None,
    normal: enum(u2) {
        None = 0,
        Normal8Bit = 1,
        Normal16Bit = 2,
        Normal32Bitf = 3,
    } = .None,
    vertex: enum(u2) {
        None = 0,
        Vertex8Bit = 1,
        Vertex16Bit = 2,
        Vertex32Bitf = 3,
    },
    weight: enum(u2) {
        None = 0,
        Weight8Bit = 1,
        Weight16Bit = 2,
        Weight32Bitf = 3,
    } = .None,
    index: enum(u3) {
        None = 0,
        Index8Bit = 1,
        Index16Bit = 2,
    } = .None,
    weight_count: enum(u4) {
        Weight_1 = 0,
        Weight_4 = 3,
        Weight_5 = 4,
        Weight_6 = 5,
        Weight_7 = 6,
        Weight_8 = 7,
    } = .Weight_1,
    vertex_count: enum(u5) {
        Vertex_1 = 0,
        Vertex_2 = 1,
        Vertex_3 = 2,
        Vertex_4 = 3,
        Vertex_5 = 4,
        Vertex_6 = 5,
        Vertex_7 = 6,
        Vertex_8 = 7,
    } = .Vertex_1,
    transform: enum(u1) {
        Transform3D = 0,
        Transform2D = 1, // Skips transforming vertex
    },
};
