
typedef unsigned char __u_char;
typedef unsigned short int __u_short;
typedef unsigned int __u_int;
typedef unsigned long int __u_long;
typedef signed char __int8_t;
typedef unsigned char __uint8_t;
typedef signed short int __int16_t;
typedef unsigned short int __uint16_t;
typedef signed int __int32_t;
typedef unsigned int __uint32_t;
typedef signed long int __int64_t;
typedef unsigned long int __uint64_t;
typedef __int8_t __int_least8_t;
typedef __uint8_t __uint_least8_t;
typedef __int16_t __int_least16_t;
typedef __uint16_t __uint_least16_t;
typedef __int32_t __int_least32_t;
typedef __uint32_t __uint_least32_t;
typedef __int64_t __int_least64_t;
typedef __uint64_t __uint_least64_t;
typedef long int __quad_t;
typedef unsigned long int __u_quad_t;
typedef long int __intmax_t;
typedef unsigned long int __uintmax_t;
typedef unsigned long int __dev_t;
typedef unsigned int __uid_t;
typedef unsigned int __gid_t;
typedef unsigned long int __ino_t;
typedef unsigned long int __ino64_t;
typedef unsigned int __mode_t;
typedef unsigned long int __nlink_t;
typedef long int __off_t;
typedef long int __off64_t;
typedef int __pid_t;
typedef struct { int __val[2]; } __fsid_t;
typedef long int __clock_t;
typedef unsigned long int __rlim_t;
typedef unsigned long int __rlim64_t;
typedef unsigned int __id_t;
typedef long int __time_t;
typedef unsigned int __useconds_t;
typedef long int __suseconds_t;
typedef long int __suseconds64_t;
typedef int __daddr_t;
typedef int __key_t;
typedef int __clockid_t;
typedef void * __timer_t;
typedef long int __blksize_t;
typedef long int __blkcnt_t;
typedef long int __blkcnt64_t;
typedef unsigned long int __fsblkcnt_t;
typedef unsigned long int __fsblkcnt64_t;
typedef unsigned long int __fsfilcnt_t;
typedef unsigned long int __fsfilcnt64_t;
typedef long int __fsword_t;
typedef long int __ssize_t;
typedef long int __syscall_slong_t;
typedef unsigned long int __syscall_ulong_t;
typedef __off64_t __loff_t;
typedef char *__caddr_t;
typedef long int __intptr_t;
typedef unsigned int __socklen_t;
typedef int __sig_atomic_t;
typedef float float_t;
typedef double double_t;
int __fpclassify (double __value) 
     ;
int __signbit (double __value) 
     ;
int __isinf (double __value) 
  ;
int __finite (double __value) 
  ;
int __isnan (double __value) 
  ;
int __iseqsig (double __x, double __y) ;
int __issignaling (double __value) 
     ;
 double acos (double __x) ;
 double asin (double __x) ;
 double atan (double __x) ;
 double atan2 (double __y, double __x) ;
 double cos (double __x) ;
 double sin (double __x) ;
 double tan (double __x) ;
 double cosh (double __x) ;
 double sinh (double __x) ;
 double tanh (double __x) ;
 double acosh (double __x) ;
 double asinh (double __x) ;
 double atanh (double __x) ;
 double exp (double __x) ;
double frexp (double __x, int *__exponent) ;
double ldexp (double __x, int __exponent) ;
 double log (double __x) ;
 double log10 (double __x) ;
double modf (double __x, double *__iptr) ;
 double expm1 (double __x) ;
 double log1p (double __x) ;
double logb (double __x) ;
 double exp2 (double __x) ;
 double log2 (double __x) ;
 double pow (double __x, double __y) ;
double sqrt (double __x) ;
 double hypot (double __x, double __y) ;
 double cbrt (double __x) ;
double ceil (double __x) ;
double fabs (double __x) ;
double floor (double __x) ;
double fmod (double __x, double __y) ;
int isinf (double __value) 
  ;
int finite (double __value) 
  ;
double drem (double __x, double __y) ;
double significand (double __x) ;
double copysign (double __x, double __y) ;
double nan (const char *__tagb) ;
int isnan (double __value) 
  ;
double j0 (double) ;
double j1 (double) ;
double jn (int, double) ;
double y0 (double) ;
double y1 (double) ;
double yn (int, double) ;
 double erf (double) ;
 double erfc (double) ;
double lgamma (double) ;
double tgamma (double) ;
double gamma (double) ;
double lgamma_r (double, int *__signgamp) ;
double rint (double __x) ;
double nextafter (double __x, double __y) ;
double nexttoward (double __x, double __y) ;
double remainder (double __x, double __y) ;
double scalbn (double __x, int __n) ;
int ilogb (double __x) ;
double scalbln (double __x, long int __n) ;
double nearbyint (double __x) ;
double round (double __x) ;
double trunc (double __x) ;
double remquo (double __x, double __y, int *__quo) ;
long int lrint (double __x) ;
__extension__
long long int llrint (double __x) ;
long int lround (double __x) ;
__extension__
long long int llround (double __x) ;
double fdim (double __x, double __y) ;
double fmax (double __x, double __y) ;
double fmin (double __x, double __y) ;
double fma (double __x, double __y, double __z) ;
double scalb (double __x, double __n) ;
int __fpclassifyf (float __value) 
     ;
int __signbitf (float __value) 
     ;
int __isinff (float __value) 
  ;
int __finitef (float __value) 
  ;
int __isnanf (float __value) 
  ;
int __iseqsigf (float __x, float __y) ;
int __issignalingf (float __value) 
     ;
 float acosf (float __x) ;
 float asinf (float __x) ;
 float atanf (float __x) ;
 float atan2f (float __y, float __x) ;
 float cosf (float __x) ;
 float sinf (float __x) ;
 float tanf (float __x) ;
 float coshf (float __x) ;
 float sinhf (float __x) ;
 float tanhf (float __x) ;
 float acoshf (float __x) ;
 float asinhf (float __x) ;
 float atanhf (float __x) ;
 float expf (float __x) ;
float frexpf (float __x, int *__exponent) ;
float ldexpf (float __x, int __exponent) ;
 float logf (float __x) ;
 float log10f (float __x) ;
float modff (float __x, float *__iptr) ;
 float expm1f (float __x) ;
 float log1pf (float __x) ;
float logbf (float __x) ;
 float exp2f (float __x) ;
 float log2f (float __x) ;
 float powf (float __x, float __y) ;
float sqrtf (float __x) ;
 float hypotf (float __x, float __y) ;
 float cbrtf (float __x) ;
float ceilf (float __x) ;
float fabsf (float __x) ;
float floorf (float __x) ;
float fmodf (float __x, float __y) ;
int isinff (float __value) 
  ;
int finitef (float __value) 
  ;
float dremf (float __x, float __y) ;
float significandf (float __x) ;
float copysignf (float __x, float __y) ;
float nanf (const char *__tagb) ;
int isnanf (float __value) 
  ;
float j0f (float) ;
float j1f (float) ;
float jnf (int, float) ;
float y0f (float) ;
float y1f (float) ;
float ynf (int, float) ;
 float erff (float) ;
 float erfcf (float) ;
float lgammaf (float) ;
float tgammaf (float) ;
float gammaf (float) ;
float lgammaf_r (float, int *__signgamp) ;
float rintf (float __x) ;
float nextafterf (float __x, float __y) ;
float nexttowardf (float __x, double __y) ;
float remainderf (float __x, float __y) ;
float scalbnf (float __x, int __n) ;
int ilogbf (float __x) ;
float scalblnf (float __x, long int __n) ;
float nearbyintf (float __x) ;
float roundf (float __x) ;
float truncf (float __x) ;
float remquof (float __x, float __y, int *__quo) ;
long int lrintf (float __x) ;
__extension__
long long int llrintf (float __x) ;
long int lroundf (float __x) ;
__extension__
long long int llroundf (float __x) ;
float fdimf (float __x, float __y) ;
float fmaxf (float __x, float __y) ;
float fminf (float __x, float __y) ;
float fmaf (float __x, float __y, float __z) ;
float scalbf (float __x, float __n) ;
int __fpclassifyl (double __value) 
     ;
int __signbitl (double __value) 
     ;
int __isinfl (double __value) 
  ;
int __finitel (double __value) 
  ;
int __isnanl (double __value) 
  ;
int __iseqsigl (double __x, double __y) ;
int __issignalingl (double __value) 
     ;
 double acosl (double __x) ;
 double asinl (double __x) ;
 double atanl (double __x) ;
 double atan2l (double __y, double __x) ;
 double cosl (double __x) ;
 double sinl (double __x) ;
 double tanl (double __x) ;
 double coshl (double __x) ;
 double sinhl (double __x) ;
 double tanhl (double __x) ;
 double acoshl (double __x) ;
 double asinhl (double __x) ;
 double atanhl (double __x) ;
 double expl (double __x) ;
double frexpl (double __x, int *__exponent) ;
double ldexpl (double __x, int __exponent) ;
 double logl (double __x) ;
 double log10l (double __x) ;
double modfl (double __x, double *__iptr) ;
 double expm1l (double __x) ;
 double log1pl (double __x) ;
double logbl (double __x) ;
 double exp2l (double __x) ;
 double log2l (double __x) ;
 double powl (double __x, double __y) ;
double sqrtl (double __x) ;
 double hypotl (double __x, double __y) ;
 double cbrtl (double __x) ;
double ceill (double __x) ;
double fabsl (double __x) ;
double floorl (double __x) ;
double fmodl (double __x, double __y) ;
int isinfl (double __value) 
  ;
int finitel (double __value) 
  ;
double dreml (double __x, double __y) ;
double significandl (double __x) ;
double copysignl (double __x, double __y) ;
double nanl (const char *__tagb) ;
int isnanl (double __value) 
  ;
double j0l (double) ;
double j1l (double) ;
double jnl (int, double) ;
double y0l (double) ;
double y1l (double) ;
double ynl (int, double) ;
 double erfl (double) ;
 double erfcl (double) ;
double lgammal (double) ;
double tgammal (double) ;
double gammal (double) ;
double lgammal_r (double, int *__signgamp) ;
double rintl (double __x) ;
double nextafterl (double __x, double __y) ;
double nexttowardl (double __x, double __y) ;
double remainderl (double __x, double __y) ;
double scalbnl (double __x, int __n) ;
int ilogbl (double __x) ;
double scalblnl (double __x, long int __n) ;
double nearbyintl (double __x) ;
double roundl (double __x) ;
double truncl (double __x) ;
double remquol (double __x, double __y, int *__quo) ;
long int lrintl (double __x) ;
__extension__
long long int llrintl (double __x) ;
long int lroundl (double __x) ;
__extension__
long long int llroundl (double __x) ;
double fdiml (double __x, double __y) ;
double fmaxl (double __x, double __y) ;
double fminl (double __x, double __y) ;
double fmal (double __x, double __y, double __z) ;
double scalbl (double __x, double __n) ;
int __fpclassifyf128 (double __value) 
     ;
int __signbitf128 (double __value) 
     ;
int __isinff128 (double __value) 
  ;
int __finitef128 (double __value) 
  ;
int __isnanf128 (double __value) 
  ;
int __iseqsigf128 (double __x, double __y) ;
int __issignalingf128 (double __value) 
     ;
int signgam;



typedef long unsigned int size_t;
void *memcpy (void * __dest, const void * __src,
       size_t __n) ;
void *memmove (void *__dest, const void *__src, size_t __n)
     ;
void *memccpy (void * __dest, const void * __src,
        int __c, size_t __n)
    ;
void *memset (void *__s, int __c, size_t __n) ;
int memcmp (const void *__s1, const void *__s2, size_t __n)
     ;
int __memcmpeq (const void *__s1, const void *__s2, size_t __n)
     ;
void *memchr (const void *__s, int __c, size_t __n)
      ;
char *strcpy (char * __dest, const char * __src)
     ;
char *strncpy (char * __dest,
        const char * __src, size_t __n)
     ;
char *strcat (char * __dest, const char * __src)
     ;
char *strncat (char * __dest, const char * __src,
        size_t __n) ;
int strcmp (const char *__s1, const char *__s2)
     ;
int strncmp (const char *__s1, const char *__s2, size_t __n)
     ;
int strcoll (const char *__s1, const char *__s2)
     ;
size_t strxfrm (char * __dest,
         const char * __src, size_t __n)
    ;
struct __locale_struct
{
  struct __locale_data *__locales[13];
  const unsigned short int *__ctype_b;
  const int *__ctype_tolower;
  const int *__ctype_toupper;
  const char *__names[13];
};
typedef struct __locale_struct *__locale_t;
typedef __locale_t locale_t;
int strcoll_l (const char *__s1, const char *__s2, locale_t __l)
     ;
size_t strxfrm_l (char *__dest, const char *__src, size_t __n,
    locale_t __l) 
     ;
char *strdup (const char *__s)
     ;
char *strndup (const char *__string, size_t __n)
     ;
char *strchr (const char *__s, int __c)
     ;
char *strrchr (const char *__s, int __c)
     ;
char *strchrnul (const char *__s, int __c)
     ;
size_t strcspn (const char *__s, const char *__reject)
     ;
size_t strspn (const char *__s, const char *__accept)
     ;
char *strpbrk (const char *__s, const char *__accept)
     ;
char *strstr (const char *__haystack, const char *__needle)
     ;
char *strtok (char * __s, const char * __delim)
     ;
char *__strtok_r (char * __s,
    const char * __delim,
    char ** __save_ptr)
     ;
char *strtok_r (char * __s, const char * __delim,
         char ** __save_ptr)
     ;
char *strcasestr (const char *__haystack, const char *__needle)
     ;
void *memmem (const void *__haystack, size_t __haystacklen,
       const void *__needle, size_t __needlelen)
     
    
    ;
void *__mempcpy (void * __dest,
   const void * __src, size_t __n)
     ;
void *mempcpy (void * __dest,
        const void * __src, size_t __n)
     ;
size_t strlen (const char *__s)
     ;
size_t strnlen (const char *__string, size_t __maxlen)
     ;
char *strerror (int __errnum) ;
int strerror_r (int __errnum, char *__buf, size_t __buflen)  
    ;
char *strerror_l (int __errnum, locale_t __l) ;

int bcmp (const void *__s1, const void *__s2, size_t __n)
     ;
void bcopy (const void *__src, void *__dest, size_t __n)
  ;
void bzero (void *__s, size_t __n) ;
char *index (const char *__s, int __c)
     ;
char *rindex (const char *__s, int __c)
     ;
int ffs (int __i) ;
int ffsl (long int __l) ;
__extension__ int ffsll (long long int __ll)
     ;
int strcasecmp (const char *__s1, const char *__s2)
     ;
int strncasecmp (const char *__s1, const char *__s2, size_t __n)
     ;
int strcasecmp_l (const char *__s1, const char *__s2, locale_t __loc)
     ;
int strncasecmp_l (const char *__s1, const char *__s2,
     size_t __n, locale_t __loc)
     ;

void explicit_bzero (void *__s, size_t __n) 
    ;
char *strsep (char ** __stringp,
       const char * __delim)
     ;
char *strsignal (int __sig) ;
char *__stpcpy (char * __dest, const char * __src)
     ;
char *stpcpy (char * __dest, const char * __src)
     ;
char *__stpncpy (char * __dest,
   const char * __src, size_t __n)
     ;
char *stpncpy (char * __dest,
        const char * __src, size_t __n)
     ;
size_t strlcpy (char * __dest,
         const char * __src, size_t __n)
  ;
size_t strlcat (char * __dest,
         const char * __src, size_t __n)
  ;

typedef __int8_t int8_t;
typedef __int16_t int16_t;
typedef __int32_t int32_t;
typedef __int64_t int64_t;
typedef __uint8_t uint8_t;
typedef __uint16_t uint16_t;
typedef __uint32_t uint32_t;
typedef __uint64_t uint64_t;
typedef __int_least8_t int_least8_t;
typedef __int_least16_t int_least16_t;
typedef __int_least32_t int_least32_t;
typedef __int_least64_t int_least64_t;
typedef __uint_least8_t uint_least8_t;
typedef __uint_least16_t uint_least16_t;
typedef __uint_least32_t uint_least32_t;
typedef __uint_least64_t uint_least64_t;
typedef signed char int_fast8_t;
typedef long int int_fast16_t;
typedef long int int_fast32_t;
typedef long int int_fast64_t;
typedef unsigned char uint_fast8_t;
typedef unsigned long int uint_fast16_t;
typedef unsigned long int uint_fast32_t;
typedef unsigned long int uint_fast64_t;
typedef long int intptr_t;
typedef unsigned long int uintptr_t;
typedef __intmax_t intmax_t;
typedef __uintmax_t uintmax_t;

void __assert_fail (const char *__assertion, const char *__file,
      unsigned int __line, const char *__function)
     ;
void __assert_perror_fail (int __errnum, const char *__file,
      unsigned int __line, const char *__function)
     ;
void __assert (const char *__assertion, const char *__file, int __line)
     ;



typedef struct
{
  int __count;
  struct
  {
    unsigned int __wch;
    char __wchb[4];
  } __value;
} __mbstate_t;
typedef struct _G_fpos_t
{
  __off_t __pos;
  __mbstate_t __state;
} __fpos_t;
typedef struct _G_fpos64_t
{
  __off64_t __pos;
  __mbstate_t __state;
} __fpos64_t;
struct _IO_FILE;
typedef struct _IO_FILE __FILE;
struct _IO_FILE;
typedef struct _IO_FILE FILE;
struct _IO_FILE;
struct _IO_marker;
struct _IO_codecvt;
struct _IO_wide_data;
typedef void _IO_lock_t;
struct _IO_FILE
{
  int _flags;
  char *_IO_read_ptr;
  char *_IO_read_end;
  char *_IO_read_base;
  char *_IO_write_base;
  char *_IO_write_ptr;
  char *_IO_write_end;
  char *_IO_buf_base;
  char *_IO_buf_end;
  char *_IO_save_base;
  char *_IO_backup_base;
  char *_IO_save_end;
  struct _IO_marker *_markers;
  struct _IO_FILE *_chain;
  int _fileno;
  int _flags2;
  __off_t _old_offset;
  unsigned short _cur_column;
  signed char _vtable_offset;
  char _shortbuf[1];
  _IO_lock_t *_lock;
  __off64_t _offset;
  struct _IO_codecvt *_codecvt;
  struct _IO_wide_data *_wide_data;
  struct _IO_FILE *_freeres_list;
  void *_freeres_buf;
  size_t __pad5;
  int _mode;
  char _unused2[10];
};
typedef __ssize_t cookie_read_function_t (void *__cookie, char *__buf,
                                          size_t __nbytes);
typedef __ssize_t cookie_write_function_t (void *__cookie, const char *__buf,
                                           size_t __nbytes);
typedef int cookie_seek_function_t (void *__cookie, __off64_t *__pos, int __w);
typedef int cookie_close_function_t (void *__cookie);
typedef struct _IO_cookie_io_functions_t
{
  cookie_read_function_t *read;
  cookie_write_function_t *write;
  cookie_seek_function_t *seek;
  cookie_close_function_t *close;
} cookie_io_functions_t;

typedef __off_t off_t;
typedef __ssize_t ssize_t;
typedef __fpos_t fpos_t;
FILE *stdin;
FILE *stdout;
FILE *stderr;
int remove (const char *__filename) ;
int rename (const char *__old, const char *__new) ;
int renameat (int __oldfd, const char *__old, int __newfd,
       const char *__new) ;
int fclose (FILE *__stream) ;
FILE *tmpfile (void)
   ;
char *tmpnam (char[20])  ;
char *tmpnam_r (char __s[20])  ;
char *tempnam (const char *__dir, const char *__pfx)
   ;
int fflush (FILE *__stream);
int fflush_unlocked (FILE *__stream);
FILE *fopen (const char * __filename,
      const char * __modes)
   ;
FILE *freopen (const char * __filename,
        const char * __modes,
        FILE * __stream) ;
FILE *fdopen (int __fd, const char *__modes) 
   ;
FILE *fopencookie (void * __magic_cookie,
     const char * __modes,
     cookie_io_functions_t __io_funcs) 
   ;
FILE *fmemopen (void *__s, size_t __len, const char *__modes)
   ;
FILE *open_memstream (char **__bufloc, size_t *__sizeloc) 
   ;
void setbuf (FILE * __stream, char * __buf) 
  ;
int setvbuf (FILE * __stream, char * __buf,
      int __modes, size_t __n) ;
void setbuffer (FILE * __stream, char * __buf,
         size_t __size) ;
void setlinebuf (FILE *__stream) ;

























int fgetc (FILE *__stream) ;
int getc (FILE *__stream) ;
int getchar (void);
int getc_unlocked (FILE *__stream) ;
int getchar_unlocked (void);
int fgetc_unlocked (FILE *__stream) ;
int fputc (int __c, FILE *__stream) ;
int putc (int __c, FILE *__stream) ;
int putchar (int __c);
int fputc_unlocked (int __c, FILE *__stream) ;
int putc_unlocked (int __c, FILE *__stream) ;
int putchar_unlocked (int __c);
int getw (FILE *__stream) ;
int putw (int __w, FILE *__stream) ;
char *fgets (char * __s, int __n, FILE * __stream)
     ;
__ssize_t __getdelim (char ** __lineptr,
                             size_t * __n, int __delimiter,
                             FILE * __stream) ;
__ssize_t getdelim (char ** __lineptr,
                           size_t * __n, int __delimiter,
                           FILE * __stream) ;
__ssize_t getline (char ** __lineptr,
                          size_t * __n,
                          FILE * __stream) ;
int fputs (const char * __s, FILE * __stream)
  ;
int puts (const char *__s);
int ungetc (int __c, FILE *__stream) ;
size_t fread (void * __ptr, size_t __size,
       size_t __n, FILE * __stream)
  ;
size_t fwrite (const void * __ptr, size_t __size,
        size_t __n, FILE * __s) ;
size_t fread_unlocked (void * __ptr, size_t __size,
         size_t __n, FILE * __stream)
  ;
size_t fwrite_unlocked (const void * __ptr, size_t __size,
          size_t __n, FILE * __stream)
  ;
int fseek (FILE *__stream, long int __off, int __whence)
  ;
long int ftell (FILE *__stream) ;
void rewind (FILE *__stream) ;
int fseeko (FILE *__stream, __off_t __off, int __whence)
  ;
__off_t ftello (FILE *__stream) ;
int fgetpos (FILE * __stream, fpos_t * __pos)
  ;
int fsetpos (FILE *__stream, const fpos_t *__pos) ;
void clearerr (FILE *__stream) ;
int feof (FILE *__stream) ;
int ferror (FILE *__stream) ;
void clearerr_unlocked (FILE *__stream) ;
int feof_unlocked (FILE *__stream) ;
int ferror_unlocked (FILE *__stream) ;
void perror (const char *__s) ;
int fileno (FILE *__stream) ;
int fileno_unlocked (FILE *__stream) ;
int pclose (FILE *__stream) ;
FILE *popen (const char *__command, const char *__modes)
   ;
char *ctermid (char *__s) 
  ;
void flockfile (FILE *__stream) ;
int ftrylockfile (FILE *__stream) ;
void funlockfile (FILE *__stream) ;
int __uflow (FILE *);
int __overflow (FILE *, int);

void
platform_main_begin(void)
{
}
void
platform_main_end(uint32_t crc, int flag)
{

}
int8_t
(safe_unary_minus_func_int8_t_s)(int8_t si )
{
 
  return
    -si;
}
int8_t
(safe_add_func_int8_t_s_s)(int8_t si1, int8_t si2 )
{
 
  return
    (si1 + si2);
}
int8_t
(safe_sub_func_int8_t_s_s)(int8_t si1, int8_t si2 )
{
 
  return
    (si1 - si2);
}
int8_t
(safe_mul_func_int8_t_s_s)(int8_t si1, int8_t si2 )
{
 
  return
    si1 * si2;
}
int8_t
(safe_mod_func_int8_t_s_s)(int8_t si1, int8_t si2 )
{
 
  return
    ((si2 == 0) || ((si1 == (-128)) && (si2 == (-1)))) ?
    ((si1)) :
    (si1 % si2);
}
int8_t
(safe_div_func_int8_t_s_s)(int8_t si1, int8_t si2 )
{
 
  return
    ((si2 == 0) || ((si1 == (-128)) && (si2 == (-1)))) ?
    ((si1)) :
    (si1 / si2);
}
int8_t
(safe_lshift_func_int8_t_s_s)(int8_t left, int right )
{
 
  return
    ((left < 0) || (((int)right) < 0) || (((int)right) >= 32) || (left > ((127) >> ((int)right)))) ?
    ((left)) :
    (left << ((int)right));
}
int8_t
(safe_lshift_func_int8_t_s_u)(int8_t left, unsigned int right )
{
 
  return
    ((left < 0) || (((unsigned int)right) >= 32) || (left > ((127) >> ((unsigned int)right)))) ?
    ((left)) :
    (left << ((unsigned int)right));
}
int8_t
(safe_rshift_func_int8_t_s_s)(int8_t left, int right )
{
 
  return
    ((left < 0) || (((int)right) < 0) || (((int)right) >= 32))?
    ((left)) :
    (left >> ((int)right));
}
int8_t
(safe_rshift_func_int8_t_s_u)(int8_t left, unsigned int right )
{
 
  return
    ((left < 0) || (((unsigned int)right) >= 32)) ?
    ((left)) :
    (left >> ((unsigned int)right));
}
int16_t
(safe_unary_minus_func_int16_t_s)(int16_t si )
{
 
  return
    -si;
}
int16_t
(safe_add_func_int16_t_s_s)(int16_t si1, int16_t si2 )
{
 
  return
    (si1 + si2);
}
int16_t
(safe_sub_func_int16_t_s_s)(int16_t si1, int16_t si2 )
{
 
  return
    (si1 - si2);
}
int16_t
(safe_mul_func_int16_t_s_s)(int16_t si1, int16_t si2 )
{
 
  return
    si1 * si2;
}
int16_t
(safe_mod_func_int16_t_s_s)(int16_t si1, int16_t si2 )
{
 
  return
    ((si2 == 0) || ((si1 == (-32767-1)) && (si2 == (-1)))) ?
    ((si1)) :
    (si1 % si2);
}
int16_t
(safe_div_func_int16_t_s_s)(int16_t si1, int16_t si2 )
{
 
  return
    ((si2 == 0) || ((si1 == (-32767-1)) && (si2 == (-1)))) ?
    ((si1)) :
    (si1 / si2);
}
int16_t
(safe_lshift_func_int16_t_s_s)(int16_t left, int right )
{
 
  return
    ((left < 0) || (((int)right) < 0) || (((int)right) >= 32) || (left > ((32767) >> ((int)right)))) ?
    ((left)) :
    (left << ((int)right));
}
int16_t
(safe_lshift_func_int16_t_s_u)(int16_t left, unsigned int right )
{
 
  return
    ((left < 0) || (((unsigned int)right) >= 32) || (left > ((32767) >> ((unsigned int)right)))) ?
    ((left)) :
    (left << ((unsigned int)right));
}
int16_t
(safe_rshift_func_int16_t_s_s)(int16_t left, int right )
{
 
  return
    ((left < 0) || (((int)right) < 0) || (((int)right) >= 32))?
    ((left)) :
    (left >> ((int)right));
}
int16_t
(safe_rshift_func_int16_t_s_u)(int16_t left, unsigned int right )
{
 
  return
    ((left < 0) || (((unsigned int)right) >= 32)) ?
    ((left)) :
    (left >> ((unsigned int)right));
}
int32_t
(safe_unary_minus_func_int32_t_s)(int32_t si )
{
 
  return
    (si==(-2147483647-1)) ?
    ((si)) :
    -si;
}
int32_t
(safe_add_func_int32_t_s_s)(int32_t si1, int32_t si2 )
{
 
  return
    (((si1>0) && (si2>0) && (si1 > ((2147483647)-si2))) || ((si1<0) && (si2<0) && (si1 < ((-2147483647-1)-si2)))) ?
    ((si1)) :
    (si1 + si2);
}
int32_t
(safe_sub_func_int32_t_s_s)(int32_t si1, int32_t si2 )
{
 
  return
    (((si1^si2) & (((si1 ^ ((si1^si2) & (~(2147483647))))-si2)^si2)) < 0) ?
    ((si1)) :
    (si1 - si2);
}
int32_t
(safe_mul_func_int32_t_s_s)(int32_t si1, int32_t si2 )
{
 
  return
    (((si1 > 0) && (si2 > 0) && (si1 > ((2147483647) / si2))) || ((si1 > 0) && (si2 <= 0) && (si2 < ((-2147483647-1) / si1))) || ((si1 <= 0) && (si2 > 0) && (si1 < ((-2147483647-1) / si2))) || ((si1 <= 0) && (si2 <= 0) && (si1 != 0) && (si2 < ((2147483647) / si1)))) ?
    ((si1)) :
    si1 * si2;
}
int32_t
(safe_mod_func_int32_t_s_s)(int32_t si1, int32_t si2 )
{
 
  return
    ((si2 == 0) || ((si1 == (-2147483647-1)) && (si2 == (-1)))) ?
    ((si1)) :
    (si1 % si2);
}
int32_t
(safe_div_func_int32_t_s_s)(int32_t si1, int32_t si2 )
{
 
  return
    ((si2 == 0) || ((si1 == (-2147483647-1)) && (si2 == (-1)))) ?
    ((si1)) :
    (si1 / si2);
}
int32_t
(safe_lshift_func_int32_t_s_s)(int32_t left, int right )
{
 
  return
    ((left < 0) || (((int)right) < 0) || (((int)right) >= 32) || (left > ((2147483647) >> ((int)right)))) ?
    ((left)) :
    (left << ((int)right));
}
int32_t
(safe_lshift_func_int32_t_s_u)(int32_t left, unsigned int right )
{
 
  return
    ((left < 0) || (((unsigned int)right) >= 32) || (left > ((2147483647) >> ((unsigned int)right)))) ?
    ((left)) :
    (left << ((unsigned int)right));
}
int32_t
(safe_rshift_func_int32_t_s_s)(int32_t left, int right )
{
 
  return
    ((left < 0) || (((int)right) < 0) || (((int)right) >= 32))?
    ((left)) :
    (left >> ((int)right));
}
int32_t
(safe_rshift_func_int32_t_s_u)(int32_t left, unsigned int right )
{
 
  return
    ((left < 0) || (((unsigned int)right) >= 32)) ?
    ((left)) :
    (left >> ((unsigned int)right));
}
int64_t
(safe_unary_minus_func_int64_t_s)(int64_t si )
{
 
  return
    (si==(-9223372036854775807L -1)) ?
    ((si)) :
    -si;
}
int64_t
(safe_add_func_int64_t_s_s)(int64_t si1, int64_t si2 )
{
 
  return
    (((si1>0) && (si2>0) && (si1 > ((9223372036854775807L)-si2))) || ((si1<0) && (si2<0) && (si1 < ((-9223372036854775807L -1)-si2)))) ?
    ((si1)) :
    (si1 + si2);
}
int64_t
(safe_sub_func_int64_t_s_s)(int64_t si1, int64_t si2 )
{
 
  return
    (((si1^si2) & (((si1 ^ ((si1^si2) & (~(9223372036854775807L))))-si2)^si2)) < 0) ?
    ((si1)) :
    (si1 - si2);
}
int64_t
(safe_mul_func_int64_t_s_s)(int64_t si1, int64_t si2 )
{
 
  return
    (((si1 > 0) && (si2 > 0) && (si1 > ((9223372036854775807L) / si2))) || ((si1 > 0) && (si2 <= 0) && (si2 < ((-9223372036854775807L -1) / si1))) || ((si1 <= 0) && (si2 > 0) && (si1 < ((-9223372036854775807L -1) / si2))) || ((si1 <= 0) && (si2 <= 0) && (si1 != 0) && (si2 < ((9223372036854775807L) / si1)))) ?
    ((si1)) :
    si1 * si2;
}
int64_t
(safe_mod_func_int64_t_s_s)(int64_t si1, int64_t si2 )
{
 
  return
    ((si2 == 0) || ((si1 == (-9223372036854775807L -1)) && (si2 == (-1)))) ?
    ((si1)) :
    (si1 % si2);
}
int64_t
(safe_div_func_int64_t_s_s)(int64_t si1, int64_t si2 )
{
 
  return
    ((si2 == 0) || ((si1 == (-9223372036854775807L -1)) && (si2 == (-1)))) ?
    ((si1)) :
    (si1 / si2);
}
int64_t
(safe_lshift_func_int64_t_s_s)(int64_t left, int right )
{
 
  return
    ((left < 0) || (((int)right) < 0) || (((int)right) >= 32) || (left > ((9223372036854775807L) >> ((int)right)))) ?
    ((left)) :
    (left << ((int)right));
}
int64_t
(safe_lshift_func_int64_t_s_u)(int64_t left, unsigned int right )
{
 
  return
    ((left < 0) || (((unsigned int)right) >= 32) || (left > ((9223372036854775807L) >> ((unsigned int)right)))) ?
    ((left)) :
    (left << ((unsigned int)right));
}
int64_t
(safe_rshift_func_int64_t_s_s)(int64_t left, int right )
{
 
  return
    ((left < 0) || (((int)right) < 0) || (((int)right) >= 32))?
    ((left)) :
    (left >> ((int)right));
}
int64_t
(safe_rshift_func_int64_t_s_u)(int64_t left, unsigned int right )
{
 
  return
    ((left < 0) || (((unsigned int)right) >= 32)) ?
    ((left)) :
    (left >> ((unsigned int)right));
}
uint8_t
(safe_unary_minus_func_uint8_t_u)(uint8_t ui )
{
 
  return -ui;
}
uint8_t
(safe_add_func_uint8_t_u_u)(uint8_t ui1, uint8_t ui2 )
{
 
  return ui1 + ui2;
}
uint8_t
(safe_sub_func_uint8_t_u_u)(uint8_t ui1, uint8_t ui2 )
{
 
  return ui1 - ui2;
}
uint8_t
(safe_mul_func_uint8_t_u_u)(uint8_t ui1, uint8_t ui2 )
{
 
  return ((unsigned int)ui1) * ((unsigned int)ui2);
}
uint8_t
(safe_mod_func_uint8_t_u_u)(uint8_t ui1, uint8_t ui2 )
{
 
  return
    (ui2 == 0) ?
    ((ui1)) :
    (ui1 % ui2);
}
uint8_t
(safe_div_func_uint8_t_u_u)(uint8_t ui1, uint8_t ui2 )
{
 
  return
    (ui2 == 0) ?
    ((ui1)) :
    (ui1 / ui2);
}
uint8_t
(safe_lshift_func_uint8_t_u_s)(uint8_t left, int right )
{
 
  return
    ((((int)right) < 0) || (((int)right) >= 32) || (left > ((255) >> ((int)right)))) ?
    ((left)) :
    (left << ((int)right));
}
uint8_t
(safe_lshift_func_uint8_t_u_u)(uint8_t left, unsigned int right )
{
 
  return
    ((((unsigned int)right) >= 32) || (left > ((255) >> ((unsigned int)right)))) ?
    ((left)) :
    (left << ((unsigned int)right));
}
uint8_t
(safe_rshift_func_uint8_t_u_s)(uint8_t left, int right )
{
 
  return
    ((((int)right) < 0) || (((int)right) >= 32)) ?
    ((left)) :
    (left >> ((int)right));
}
uint8_t
(safe_rshift_func_uint8_t_u_u)(uint8_t left, unsigned int right )
{
 
  return
    (((unsigned int)right) >= 32) ?
    ((left)) :
    (left >> ((unsigned int)right));
}
uint16_t
(safe_unary_minus_func_uint16_t_u)(uint16_t ui )
{
 
  return -ui;
}
uint16_t
(safe_add_func_uint16_t_u_u)(uint16_t ui1, uint16_t ui2 )
{
 
  return ui1 + ui2;
}
uint16_t
(safe_sub_func_uint16_t_u_u)(uint16_t ui1, uint16_t ui2 )
{
 
  return ui1 - ui2;
}
uint16_t
(safe_mul_func_uint16_t_u_u)(uint16_t ui1, uint16_t ui2 )
{
 
  return ((unsigned int)ui1) * ((unsigned int)ui2);
}
uint16_t
(safe_mod_func_uint16_t_u_u)(uint16_t ui1, uint16_t ui2 )
{
 
  return
    (ui2 == 0) ?
    ((ui1)) :
    (ui1 % ui2);
}
uint16_t
(safe_div_func_uint16_t_u_u)(uint16_t ui1, uint16_t ui2 )
{
 
  return
    (ui2 == 0) ?
    ((ui1)) :
    (ui1 / ui2);
}
uint16_t
(safe_lshift_func_uint16_t_u_s)(uint16_t left, int right )
{
 
  return
    ((((int)right) < 0) || (((int)right) >= 32) || (left > ((65535) >> ((int)right)))) ?
    ((left)) :
    (left << ((int)right));
}
uint16_t
(safe_lshift_func_uint16_t_u_u)(uint16_t left, unsigned int right )
{
 
  return
    ((((unsigned int)right) >= 32) || (left > ((65535) >> ((unsigned int)right)))) ?
    ((left)) :
    (left << ((unsigned int)right));
}
uint16_t
(safe_rshift_func_uint16_t_u_s)(uint16_t left, int right )
{
 
  return
    ((((int)right) < 0) || (((int)right) >= 32)) ?
    ((left)) :
    (left >> ((int)right));
}
uint16_t
(safe_rshift_func_uint16_t_u_u)(uint16_t left, unsigned int right )
{
 
  return
    (((unsigned int)right) >= 32) ?
    ((left)) :
    (left >> ((unsigned int)right));
}
uint32_t
(safe_unary_minus_func_uint32_t_u)(uint32_t ui )
{
 
  return -ui;
}
uint32_t
(safe_add_func_uint32_t_u_u)(uint32_t ui1, uint32_t ui2 )
{
 
  return ui1 + ui2;
}
uint32_t
(safe_sub_func_uint32_t_u_u)(uint32_t ui1, uint32_t ui2 )
{
 
  return ui1 - ui2;
}
uint32_t
(safe_mul_func_uint32_t_u_u)(uint32_t ui1, uint32_t ui2 )
{
 
  return ((unsigned int)ui1) * ((unsigned int)ui2);
}
uint32_t
(safe_mod_func_uint32_t_u_u)(uint32_t ui1, uint32_t ui2 )
{
 
  return
    (ui2 == 0) ?
    ((ui1)) :
    (ui1 % ui2);
}
uint32_t
(safe_div_func_uint32_t_u_u)(uint32_t ui1, uint32_t ui2 )
{
 
  return
    (ui2 == 0) ?
    ((ui1)) :
    (ui1 / ui2);
}
uint32_t
(safe_lshift_func_uint32_t_u_s)(uint32_t left, int right )
{
 
  return
    ((((int)right) < 0) || (((int)right) >= 32) || (left > ((4294967295U) >> ((int)right)))) ?
    ((left)) :
    (left << ((int)right));
}
uint32_t
(safe_lshift_func_uint32_t_u_u)(uint32_t left, unsigned int right )
{
 
  return
    ((((unsigned int)right) >= 32) || (left > ((4294967295U) >> ((unsigned int)right)))) ?
    ((left)) :
    (left << ((unsigned int)right));
}
uint32_t
(safe_rshift_func_uint32_t_u_s)(uint32_t left, int right )
{
 
  return
    ((((int)right) < 0) || (((int)right) >= 32)) ?
    ((left)) :
    (left >> ((int)right));
}
uint32_t
(safe_rshift_func_uint32_t_u_u)(uint32_t left, unsigned int right )
{
 
  return
    (((unsigned int)right) >= 32) ?
    ((left)) :
    (left >> ((unsigned int)right));
}
uint64_t
(safe_unary_minus_func_uint64_t_u)(uint64_t ui )
{
 
  return -ui;
}
uint64_t
(safe_add_func_uint64_t_u_u)(uint64_t ui1, uint64_t ui2 )
{
 
  return ui1 + ui2;
}
uint64_t
(safe_sub_func_uint64_t_u_u)(uint64_t ui1, uint64_t ui2 )
{
 
  return ui1 - ui2;
}
uint64_t
(safe_mul_func_uint64_t_u_u)(uint64_t ui1, uint64_t ui2 )
{
 
  return ((unsigned long long)ui1) * ((unsigned long long)ui2);
}
uint64_t
(safe_mod_func_uint64_t_u_u)(uint64_t ui1, uint64_t ui2 )
{
 
  return
    (ui2 == 0) ?
    ((ui1)) :
    (ui1 % ui2);
}
uint64_t
(safe_div_func_uint64_t_u_u)(uint64_t ui1, uint64_t ui2 )
{
 
  return
    (ui2 == 0) ?
    ((ui1)) :
    (ui1 / ui2);
}
uint64_t
(safe_lshift_func_uint64_t_u_s)(uint64_t left, int right )
{
 
  return
    ((((int)right) < 0) || (((int)right) >= 32) || (left > ((18446744073709551615UL) >> ((int)right)))) ?
    ((left)) :
    (left << ((int)right));
}
uint64_t
(safe_lshift_func_uint64_t_u_u)(uint64_t left, unsigned int right )
{
 
  return
    ((((unsigned int)right) >= 32) || (left > ((18446744073709551615UL) >> ((unsigned int)right)))) ?
    ((left)) :
    (left << ((unsigned int)right));
}
uint64_t
(safe_rshift_func_uint64_t_u_s)(uint64_t left, int right )
{
 
  return
    ((((int)right) < 0) || (((int)right) >= 32)) ?
    ((left)) :
    (left >> ((int)right));
}
uint64_t
(safe_rshift_func_uint64_t_u_u)(uint64_t left, unsigned int right )
{
 
  return
    (((unsigned int)right) >= 32) ?
    ((left)) :
    (left >> ((unsigned int)right));
}
float
(safe_add_func_float_f_f)(float sf1, float sf2 )
{
 
  return
    (((0.5f * sf1) + (0.5f * sf2)) > (0.5f * 3.40282346638528859811704183484516925e+38F)) ?
    (sf1) :
    (sf1 + sf2);
}
float
(safe_sub_func_float_f_f)(float sf1, float sf2 )
{
 
  return
    (((0.5f * sf1) - (0.5f * sf2)) > (0.5f * 3.40282346638528859811704183484516925e+38F)) ?
    (sf1) :
    (sf1 - sf2);
}
float
(safe_mul_func_float_f_f)(float sf1, float sf2 )
{
 
  return
    (((0x1.0p-100f * sf1) * (0x1.0p-28f * sf2)) > (0x1.0p-100f * (0x1.0p-28f * 3.40282346638528859811704183484516925e+38F))) ?
    (sf1) :
    (sf1 * sf2);
}
float
(safe_div_func_float_f_f)(float sf1, float sf2 )
{
 
  return
    (((sf2) < 1.0f) && (((sf2 == 0.0f) || (((0x1.0p-49f * sf1) / (0x1.0p100f * sf2))) > (0x1.0p-100f * (0x1.0p-49f * 3.40282346638528859811704183484516925e+38F))))) ?
    (sf1) :
    (sf1 / sf2);
}
double
(safe_add_func_double_f_f)(double sf1, double sf2 )
{
 
  return
    (fabs((0.5 * sf1) + (0.5 * sf2)) > (0.5 * ((double)1.79769313486231570814527423731704357e+308))) ?
    (sf1) :
    (sf1 + sf2);
}
double
(safe_sub_func_double_f_f)(double sf1, double sf2 )
{
 
  return
    (fabs((0.5 * sf1) - (0.5 * sf2)) > (0.5 * ((double)1.79769313486231570814527423731704357e+308))) ?
    (sf1) :
    (sf1 - sf2);
}
double
(safe_mul_func_double_f_f)(double sf1, double sf2 )
{
 
  return
    (fabs((0x1.0p-100 * sf1) * (0x1.0p-924 * sf2)) > (0x1.0p-100 * (0x1.0p-924 * ((double)1.79769313486231570814527423731704357e+308)))) ?
    (sf1) :
    (sf1 * sf2);
}
double
(safe_div_func_double_f_f)(double sf1, double sf2 )
{
 
  return
    ((fabs(sf2) < 1.0) && (((sf2 == 0.0) || (fabs((0x1.0p-974 * sf1) / (0x1.0p100 * sf2))) > (0x1.0p-100 * (0x1.0p-974 * ((double)1.79769313486231570814527423731704357e+308)))))) ?
    (sf1) :
    (sf1 / sf2);
}
int32_t
(safe_convert_func_float_to_int32_t)(float sf1 )
{
 
  return
    ((sf1 <= (-2147483647-1)) || (sf1 >= (2147483647))) ?
    ((2147483647)) :
    ((int32_t)(sf1));
}
uint32_t crc32_tab[256];
uint32_t crc32_context = 0xFFFFFFFFUL;
void
crc32_gentab (void)
{
 uint32_t crc;
 const uint32_t poly = 0xEDB88320UL;
 int i, j;
 for (i = 0; i < 256; i++) {
  crc = i;
  for (j = 8; j > 0; j--) {
   if (crc & 1) {
    crc = (crc >> 1) ^ poly;
   } else {
    crc >>= 1;
   }
  }
  crc32_tab[i] = crc;
 }
}
void
crc32_byte (uint8_t b) {
 crc32_context =
  ((crc32_context >> 8) & 0x00FFFFFF) ^
  crc32_tab[(crc32_context ^ b) & 0xFF];
}
void
crc32_8bytes (uint64_t val)
{
 crc32_byte ((val>>0) & 0xff);
 crc32_byte ((val>>8) & 0xff);
 crc32_byte ((val>>16) & 0xff);
 crc32_byte ((val>>24) & 0xff);
 crc32_byte ((val>>32) & 0xff);
 crc32_byte ((val>>40) & 0xff);
 crc32_byte ((val>>48) & 0xff);
 crc32_byte ((val>>56) & 0xff);
}
void
transparent_crc (uint64_t val, int flag)
{
 crc32_8bytes(val);
 if (flag) {

 }
}
void
transparent_crc_bytes (char *ptr, int nbytes, int flag)
{
    int i;
    for (i=0; i<nbytes; i++) {
        crc32_byte(ptr[i]);
    }
 if (flag) {

 }
}

uint8_t g_3 = 7UL;
uint8_t g_26 = 255UL;
uint8_t g_55 = 0x63L;
uint64_t g_58 = 0xEE00B46F9F111191LL;
uint64_t g_129 = 0xF772618A8B4E140BLL;
int8_t g_130 = 0L;
uint32_t g_131 = 0x4CDB194AL;
uint64_t g_134 = 0x742197F426174F58LL;
int8_t g_135 = 1L;
int16_t g_156 = 0L;
float g_164 = (-0x1.8p-1);
uint32_t g_166 = 0x3ABC2DE9L;
int32_t g_208 = 0x73BF6A40L;
uint16_t g_209 = 65533UL;
uint32_t g_222 = 4294967286UL;
int32_t g_223 = 1L;
uint64_t g_224 = 0x2019615F9F8B71BDLL;
int8_t g_236 = 0L;
int16_t g_240 = (-6L);
int64_t g_241 = 0xBD87208DD124E345LL;
uint16_t g_243 = 65535UL;
uint16_t g_246 = 1UL;
int8_t g_260 = 0xA2L;
uint32_t g_290 = 0xA9E49857L;
uint16_t g_364 = 6UL;
int16_t g_371 = 0xD053L;
int16_t g_372 = (-1L);
uint64_t g_373 = 0x41E320C176354BE9LL;
int32_t g_466 = 1L;
uint8_t g_482 = 1UL;
int64_t g_542 = 7L;
uint32_t g_621 = 18446744073709551614UL;
uint16_t g_628 = 0xC798L;
float g_649 = (-0x1.8p-1);
int8_t g_650 = 0x32L;
uint64_t g_655 = 2UL;
int64_t g_659 = (-5L);
uint16_t g_660 = 1UL;
uint16_t g_686 = 0UL;
uint32_t g_765 = 0UL;
uint8_t g_781 = 0xA4L;
int64_t g_903 = 0x75F4FEB101B36D8CLL;
int8_t g_904 = 1L;
int32_t g_905 = (-9L);
uint8_t g_910 = 0UL;
int32_t g_933 = 0x21D9A10FL;
int64_t g_944 = 0xC4909D220BD113D3LL;
uint64_t g_945 = 0UL;
int16_t g_946 = 0xC0F2L;
int32_t func_1(void);
int32_t func_6(int32_t p_7, int64_t p_8, uint32_t p_9, uint32_t p_10, int32_t p_11);
float func_12(int16_t p_13, uint8_t p_14, int16_t p_15, int32_t p_16, int64_t p_17);
uint8_t func_18(uint64_t p_19, uint16_t p_20, uint64_t p_21, int32_t p_22, uint32_t p_23);
int8_t func_47(int8_t p_48, int32_t p_49, uint64_t p_50);
int8_t func_51(uint64_t p_52, int64_t p_53, int8_t p_54);
const uint16_t func_65(uint16_t p_66);
int8_t func_71(uint8_t p_72);
uint32_t func_87(int32_t p_88, uint8_t p_89);
float func_101(const int8_t p_102, int8_t p_103, int32_t p_104, uint32_t p_105, uint32_t p_106);
int32_t func_1(void)
{
    int32_t l_2 = (-2L);
    int32_t l_404 = 0xCB865D62L;
    int32_t l_954 = 5L;
    int32_t l_955 = 0xE9B71C1FL;
    g_3--;
    g_946 &= (g_905 = ((18446744073709551613UL == l_2) == (func_6((l_404 &= (((func_12(l_2, func_18(g_3, ((safe_sub_func_uint16_t_u_u(g_26, (g_26 , (l_2 <= (safe_mod_func_uint8_t_u_u(l_2, (safe_add_func_uint8_t_u_u(3UL, g_26)))))))) && l_2), l_2, g_26, l_2), g_241, l_2, g_224) <= l_2) , 0x89F5L) , g_243)), l_2, l_2, g_240, l_2) > g_905)));
    l_955 ^= (g_659 | (l_404 = (safe_mod_func_uint16_t_u_u((((g_466 &= (l_954 ^= (((safe_mul_func_float_f_f((g_164 = (-(l_404 < ((l_404 , ((g_223 < g_243) , (g_946 > (0xB.1F952Ap-16 >= 0x9.Fp+1)))) == (safe_sub_func_float_f_f(((g_659 <= l_2) >= g_208), l_404)))))), l_2)) , g_55) || g_26))) < l_404) ^ g_655), l_404))));
    return g_130;
}
int32_t func_6(int32_t p_7, int64_t p_8, uint32_t p_9, uint32_t p_10, int32_t p_11)
{
    uint64_t l_411 = 0x95441F103B8C5382LL;
    int32_t l_419 = 0x01C752FFL;
    int32_t l_420 = 6L;
    int32_t l_445 = 0xADB60927L;
    int8_t l_462 = (-1L);
    float l_475 = 0x0.CFA0C2p+86;
    int8_t l_481 = (-3L);
    int32_t l_518 = (-3L);
    uint16_t l_546 = 0x28F6L;
    float l_895 = 0x2.9p-1;
    int32_t l_902 = 8L;
    uint64_t l_943 = 0UL;
    l_420 ^= (((safe_mul_func_uint8_t_u_u(((safe_mod_func_int8_t_s_s(8L, (safe_sub_func_uint32_t_u_u(l_411, p_9)))) <= l_411), (((+(((safe_lshift_func_uint16_t_u_u((0x013F2B214F62E680LL < (!(g_372 == p_10))), ((+((l_419 = (g_290 & (safe_mul_func_uint16_t_u_u(l_411, 0xC0EEL)))) == 4294967295UL)) , p_11))) >= g_236) || p_8)) >= 0L) > g_240))) != p_7) ^ p_10);
    if (((safe_rshift_func_int8_t_s_u((l_445 ^= ((+(l_419 = 0x7F1DL)) > ((g_222 = (safe_sub_func_uint16_t_u_u(g_58, (-1L)))) || (safe_lshift_func_uint8_t_u_s((g_58 , ((safe_div_func_uint64_t_u_u(((safe_mul_func_uint8_t_u_u(((g_222 = ((((l_411 < ((g_156 == ((safe_mod_func_uint64_t_u_u((!(((safe_mul_func_int8_t_s_s(((safe_sub_func_float_f_f(l_420, (p_8 <= (safe_sub_func_float_f_f((safe_div_func_float_f_f((l_411 < 0x1.DF5627p-77), l_411)), l_420))))) , p_10), p_10)) && p_11) && (-10L))), p_7)) > 0x9F6BFAA2CB44A2E4LL)) , 0x46B9D081L)) != p_9) <= 0x29L) ^ p_9)) , 0xD6L), l_420)) != p_11), p_11)) || g_209)), 5))))), 2)) | p_11))
    {
        uint16_t l_459 = 0xC399L;
        int32_t l_463 = 0x6FFDDD55L;
        int32_t l_519 = (-4L);
        int32_t l_653 = 0xB89DEF18L;
        int32_t l_654 = 1L;
        uint64_t l_709 = 0xBF9DD21BD2DCFC4ELL;
        const float l_766 = (-0x4.7p-1);
        int8_t l_901 = (-1L);
        int32_t l_907 = (-1L);
        int32_t l_909 = 0x640093D9L;
        l_445 = (safe_sub_func_float_f_f((g_58 != (-0x3.0253A3p-78)), (safe_div_func_float_f_f((l_463 = ((!((safe_sub_func_float_f_f(((p_9 < (safe_add_func_float_f_f(((-((safe_div_func_float_f_f(p_11, l_459)) > l_459)) == 0xB.1335DFp+18), (safe_div_func_float_f_f((g_164 = 0xA.E0362Bp-51), (g_371 > 0xE.DD31E4p-63)))))) , g_236), (-0x1.0p-1))) <= l_459)) != l_462)), l_411))));
        p_10 = ((((p_8 && ((safe_mul_func_int16_t_s_s(((l_463 == ((g_466 = 0x8CL) >= g_55)) ^ (g_3 >= (safe_mod_func_int32_t_s_s((l_420 ^= (((g_224 <= (l_463 | (safe_sub_func_uint8_t_u_u(((safe_sub_func_int32_t_s_s((9UL >= ((safe_sub_func_uint8_t_u_u(((g_223 > g_156) ^ 0x7D40L), p_7)) == 7UL)), g_373)) ^ l_463), 247UL)))) == l_463) != 0x11L)), p_9)))), p_7)) || p_11)) && l_445) , p_9) , p_10);
        for (g_223 = 0; (g_223 >= (-4)); --g_223)
        {
            uint32_t l_478 = 0xFD28B3FBL;
            l_478 = (-0x6.5p+1);
        }
        if ((safe_mul_func_int8_t_s_s(p_8, l_481)))
        {
            const uint64_t l_497 = 0xC065F73369FBF22FLL;
            int32_t l_516 = 0x1D7F9B80L;
            float l_517 = (-0x8.2p-1);
            int8_t l_554 = 0xE8L;
            int8_t l_651 = 9L;
            float l_652 = 0x9.0D7163p-75;
            ++g_482;
            g_208 |= (safe_div_func_int16_t_s_s(0x2CF1L, (0x52L || p_11)));
            g_466 &= (safe_rshift_func_uint8_t_u_s(((safe_lshift_func_uint8_t_u_u(((((safe_unary_minus_func_uint64_t_u(0x0DDC2BA1C7A0468BLL)) | ((safe_rshift_func_uint16_t_u_u((safe_unary_minus_func_int8_t_s((safe_add_func_int16_t_s_s((l_497 != (g_26 = g_482)), ((safe_mod_func_int16_t_s_s(((((g_373 & ((safe_lshift_func_uint8_t_u_u((safe_mod_func_uint64_t_u_u((l_497 < p_9), (((safe_div_func_uint16_t_u_u((safe_lshift_func_int8_t_s_s(((((l_420 = ((safe_rshift_func_uint8_t_u_s((safe_lshift_func_uint8_t_u_s((g_208 ^= ((safe_div_func_int32_t_s_s(((safe_div_func_uint32_t_u_u((0xF3L | l_445), (l_516 = g_134))) > l_518), 0x655786D4L)) & g_240)), l_497)), p_7)) == g_129)) != g_224) && 0xBF0FL) < l_497), l_481)), 0xAB7BL)) , g_3) && l_497))), p_10)) , 0x26D28A6E83F28C3CLL)) , p_8) > 0xCA5AL) , p_9), p_10)) >= g_372))))), p_8)) , l_463)) <= l_519) == 0x15L), p_10)) >= g_55), 4));
            if ((4294967295UL < l_463))
            {
                uint16_t l_543 = 0xF6C1L;
                int32_t l_547 = 0xA3791266L;
                for (p_11 = 0; (p_11 != (-16)); p_11 = safe_sub_func_uint64_t_u_u(p_11, 8))
                {
                    uint16_t l_536 = 0x78FEL;
                    int32_t l_541 = 0x86BC4DDFL;
                    for (g_482 = 13; (g_482 < 51); ++g_482)
                    {
                        if (p_7)
                            break;
                        g_164 = (l_463 , (safe_mul_func_float_f_f(((l_543 = ((safe_div_func_int16_t_s_s(g_482, (g_542 = (g_222 = (safe_mul_func_uint8_t_u_u(255UL, (((((safe_sub_func_int32_t_s_s((l_463 &= 0xDD3BD5B6L), ((safe_rshift_func_int16_t_s_s((g_243 = l_536), 14)) && 0UL))) && (-1L)) , p_7) && (((safe_rshift_func_int8_t_s_s((((l_541 = (safe_add_func_uint8_t_u_u(g_26, 0x89L))) <= l_516) , g_156), p_8)) ^ (-9L)) || g_129)) <= 18446744073709551615UL))))))) , g_3)) == g_372), l_516)));
                        return l_543;
                    }
                }
                l_547 |= (p_9 |= (safe_mod_func_int64_t_s_s(p_11, l_546)));
            }
            else
            {
                int16_t l_582 = 6L;
                float l_620 = 0x4.98AD12p-80;
                int8_t l_658 = 1L;
                for (g_134 = 0; (g_134 > 14); g_134 = safe_add_func_int32_t_s_s(g_134, 1))
                {
                    uint32_t l_583 = 4294967295UL;
                    int32_t l_584 = 2L;
                    l_419 &= (((((((safe_mul_func_int8_t_s_s((((safe_sub_func_int8_t_s_s(l_554, (safe_mod_func_int16_t_s_s((safe_mul_func_int8_t_s_s(p_8, (safe_rshift_func_uint8_t_u_u(((safe_add_func_int32_t_s_s(((safe_mod_func_uint16_t_u_u((((+(safe_div_func_int16_t_s_s((l_463 ^= 0x4414L), (g_222 |= (((((safe_rshift_func_int16_t_s_u((((((((p_11 , g_135) < l_459) | (((safe_rshift_func_int8_t_s_u(((g_466 ^= 0xDC3CB3B4L) < (safe_rshift_func_uint16_t_u_u((safe_sub_func_uint64_t_u_u((((safe_mul_func_uint16_t_u_u((safe_mul_func_uint8_t_u_u((g_208 = (l_445 = (1L ^ (safe_sub_func_int64_t_s_s((p_7 != l_582), p_8))))), p_10)), g_129)) == 0x3B6F349288DCEFEBLL) , 0x25C23AB086092011LL), p_11)), 6))), l_583)) && 247UL) , p_7)) , l_582) > 0x7AL) ^ p_8) , l_516), 15)) , l_582) && g_156) | g_129) ^ 0x8348D29ACC7DFC97LL))))) & p_10) >= l_516), 0x4A08L)) == p_11), l_582)) != g_134), p_7)))), 4L)))) < 1UL) ^ l_459), l_459)) , g_222) && l_584) || (-8L)) < l_582) < 0x0AAAL) >= 0x670BL);
                    if ((p_7 != (l_463 = (safe_rshift_func_int16_t_s_s((+l_462), ((safe_unary_minus_func_int8_t_s((l_462 , ((((l_584 | ((p_7 < 0x1BL) , (safe_rshift_func_uint8_t_u_s((g_373 | (safe_mod_func_int16_t_s_s(g_26, (safe_rshift_func_int8_t_s_u((p_11 = (safe_add_func_int16_t_s_s((p_11 != 0x95L), l_463))), 1))))), 6)))) , l_516) , p_9) > p_7)))) || g_373))))))
                    {
                        uint64_t l_605 = 0xCD880B42A95AF831LL;
                        l_463 = (safe_div_func_float_f_f((safe_sub_func_float_f_f((p_8 = p_8), p_11)), (((((safe_div_func_float_f_f(g_260, ((((l_516 = (0xC.A7A246p-15 <= l_516)) != l_582) , l_519) == (((g_222 &= (safe_rshift_func_int8_t_s_u(p_9, 6))) , 0x0.5p+1) > g_164)))) < l_605) > 0xF.05BCFAp-74) >= 0x8.720E44p-7) <= 0x3.Bp+1)));
                        g_628 = ((safe_div_func_float_f_f((safe_sub_func_float_f_f((safe_div_func_float_f_f(((((g_164 = (safe_div_func_float_f_f(((safe_sub_func_float_f_f(((safe_div_func_float_f_f(p_10, (l_516 = p_9))) > (((safe_sub_func_float_f_f((g_621 = l_620), p_7)) >= ((safe_add_func_float_f_f((-0x3.7p-1), (((l_420 = (safe_mul_func_float_f_f(((l_481 == 8L) , (l_462 , ((((((p_11 &= (safe_div_func_int16_t_s_s(0x5102L, l_554))) , l_583) , 0x5.BF2FECp+18) >= l_554) != 0x1.4p-1) < l_583))), 0x3.FED448p+3))) > g_466) >= g_372))) >= p_10)) < 0x3.AA6941p+55)), p_8)) != l_519), 0xB.BCE7E7p-13))) != 0x8.9F3DD7p+63) > g_241) != g_129), 0x0.6p+1)), p_9)), p_8)) >= p_8);
                        g_164 = ((safe_sub_func_float_f_f((safe_add_func_float_f_f((safe_mul_func_float_f_f((safe_div_func_float_f_f(((-0x8.2p-1) < (((safe_add_func_float_f_f(0x9.8p+1, l_582)) <= ((safe_sub_func_int64_t_s_s(((18446744073709551607UL && 0x6EBD144804F431C2LL) , ((safe_lshift_func_uint16_t_u_s(p_10, 2)) , (((~(safe_sub_func_int16_t_s_s(g_364, (g_466 = (p_7 = (safe_mul_func_uint8_t_u_u((l_519 , l_518), p_11))))))) > g_621) <= p_9))), p_11)) , g_236)) > l_497)), g_240)), g_58)), l_605)), 0x3.C37F6Bp-55)) >= 0x5.3p+1);
                    }
                    else
                    {
                        int32_t l_648 = (-5L);
                        l_463 ^= ((0UL ^ 4294967295UL) , (p_7 = (-3L)));
                        if (l_648)
                            continue;
                        --g_655;
                        if (l_582)
                            break;
                    }
                    return g_209;
                }
                g_660--;
                g_131 = (safe_mod_func_uint32_t_u_u((((safe_div_func_int32_t_s_s(g_26, (safe_mod_func_uint32_t_u_u((safe_mul_func_uint8_t_u_u((safe_sub_func_uint16_t_u_u((safe_lshift_func_int8_t_s_s((safe_mul_func_uint8_t_u_u((g_686 = ((((!(((((safe_mod_func_int16_t_s_s((l_546 , (safe_sub_func_int32_t_s_s(l_653, p_10))), 0x599EL)) < (safe_rshift_func_uint8_t_u_s(g_223, 6))) == (g_466 = ((g_208 |= (l_654 = l_654)) == (safe_rshift_func_uint16_t_u_s(0x53A7L, 7))))) , g_660) , p_7)) && 0x7A9DCE3C7A173E98LL) , 0UL) > g_26)), g_223)), 7)), p_9)), g_166)), p_7)))) | 0x27L) | l_516), l_518));
            }
        }
        else
        {
            float l_707 = 0xB.62D90Dp+26;
            int32_t l_708 = (-5L);
            uint8_t l_734 = 0x64L;
            const int8_t l_764 = (-1L);
            int32_t l_834 = 0xA0CFF893L;
            int32_t l_835 = 6L;
            int32_t l_906 = 0xF9D1A7B9L;
            int32_t l_908 = (-8L);
            if (((safe_mul_func_uint16_t_u_u(0UL, (safe_add_func_int32_t_s_s(l_519, (((g_208 = ((p_9 > ((safe_add_func_uint32_t_u_u((safe_lshift_func_int16_t_s_u(0xAF51L, (safe_rshift_func_uint8_t_u_s(p_8, (safe_lshift_func_int16_t_s_s(((safe_add_func_uint8_t_u_u(((safe_rshift_func_uint16_t_u_u((g_129 >= (safe_div_func_uint16_t_u_u(((safe_sub_func_uint64_t_u_u((p_10 | 0x6E67F931L), 0L)) , 0x19F3L), p_9))), 6)) , g_371), p_10)) , l_708), 10)))))), l_654)) | p_7)) != l_709)) <= 0x89F3L) ^ g_650))))) | l_708))
            {
                uint32_t l_735 = 0xA5E398C0L;
                int32_t l_736 = 0xA89CE8F9L;
                l_736 |= (safe_sub_func_int64_t_s_s((safe_sub_func_uint64_t_u_u((g_208 |= (g_655 > g_222)), ((safe_lshift_func_int16_t_s_u((safe_sub_func_int32_t_s_s((l_519 | ((p_11 = (safe_lshift_func_int16_t_s_s((l_419 &= ((safe_rshift_func_int8_t_s_s((g_466 = (safe_lshift_func_int8_t_s_s((safe_div_func_int8_t_s_s(0xBAL, (safe_mul_func_uint8_t_u_u(((safe_lshift_func_int16_t_s_s((((safe_mod_func_int64_t_s_s((((safe_mul_func_uint16_t_u_u(p_9, (0x870DFCCBL && (1L != (((l_445 ^= 0x2B92L) <= g_650) ^ g_135))))) | 2L) == l_481), l_420)) , l_734) <= p_8), p_7)) | 0xF2L), p_11)))), l_735))), p_10)) > p_8)), 14))) == p_9)), p_10)), l_734)) > p_10))), 0x7E9CE892552B3754LL));
            }
            else
            {
                int64_t l_743 = 0xF9A1E60B17A88361LL;
                int32_t l_767 = (-1L);
                l_445 &= (safe_add_func_uint8_t_u_u(((safe_sub_func_uint16_t_u_u(65535UL, (safe_rshift_func_uint16_t_u_s((l_743 ^ (safe_lshift_func_int16_t_s_s((((safe_div_func_uint64_t_u_u(((g_466 = ((((((safe_mul_func_int8_t_s_s((safe_add_func_int8_t_s_s(((safe_add_func_int32_t_s_s((safe_div_func_uint32_t_u_u((g_129 , ((safe_add_func_int64_t_s_s(g_166, p_8)) == ((((p_8 , (((safe_add_func_uint32_t_u_u((((((4294967292UL == ((safe_sub_func_int16_t_s_s(((((l_709 >= (l_463 = ((((safe_sub_func_uint8_t_u_u((((l_743 & g_208) | 2L) , 0UL), 0UL)) , g_290) <= p_7) & l_764))) , p_10) < g_246) , l_546), 0xED65L)) == g_131)) || l_519) , 0xA447L) & g_236) & 0x9B57DC0F4C987023LL), p_8)) && 9UL) && p_11)) < g_372) & l_764) < p_11))), g_135)), g_765)) < p_7), p_7)), p_8)) , g_3) & l_481) == p_9) | p_10) || 0x0C170376L)) | g_241), g_236)) > g_260) | g_55), 8))), l_481)))) , l_481), l_419));
                l_767 = 4L;
            }
            for (g_222 = 0; (g_222 >= 50); g_222 = safe_add_func_int16_t_s_s(g_222, 1))
            {
                uint16_t l_778 = 0xD4D8L;
                int32_t l_798 = (-7L);
                uint16_t l_836 = 0x702FL;
                l_420 = g_655;
                for (l_445 = (-17); (l_445 >= (-11)); l_445++)
                {
                    float l_799 = (-0x1.6p+1);
                    int32_t l_825 = 0L;
                    if ((safe_mul_func_int16_t_s_s((((safe_div_func_int8_t_s_s((((l_778--) > (g_686 && ((((p_8 && (g_134 | g_781)) , l_708) != (1UL <= ((((((p_7 |= (safe_add_func_uint32_t_u_u((safe_sub_func_int16_t_s_s((safe_rshift_func_int8_t_s_s(0L, (safe_add_func_uint16_t_u_u((safe_rshift_func_uint16_t_u_s(((((safe_lshift_func_int8_t_s_s((safe_sub_func_uint8_t_u_u(g_55, p_11)), p_9)) != 0xB6L) , 0x0A9FL) , g_58), 11)), 0L)))), l_798)), 7L))) == p_8) | 5L) , 0x71FB7C044209EEE4LL) > g_224) < 0x7FL))) != p_8))) & 0UL), p_9)) <= l_463) , g_156), l_764)))
                    {
                        uint32_t l_824 = 18446744073709551611UL;
                        if (l_778)
                            break;
                        l_420 = ((safe_sub_func_int16_t_s_s(0xA2BAL, ((safe_mul_func_uint16_t_u_u(((p_9 != (g_466 = (p_11 ^= (safe_div_func_int64_t_s_s((safe_rshift_func_int16_t_s_s((0xD7L < (safe_mod_func_int64_t_s_s((0x3E8492A5L || (((safe_add_func_int8_t_s_s((p_7 = ((-1L) | (((safe_lshift_func_uint8_t_u_s((l_546 | (1UL && (((safe_rshift_func_int16_t_s_s(((p_8 = 1L) ^ (safe_lshift_func_int16_t_s_u(((((safe_add_func_int32_t_s_s((safe_mod_func_int16_t_s_s((1L >= g_209), l_824)), 0x00F4CB2DL)) && l_778) >= g_373) <= l_419), g_781))), l_825)) ^ l_778) & l_824))), 1)) && g_466) != 1UL))), 1L)) >= l_519) , (-6L))), 0xF741A4A350E4DEC4LL))), 1)), 0x2410F8B55F6B3821LL))))) , p_9), g_260)) && 0UL))) , 1L);
                    }
                    else
                    {
                        const int16_t l_826 = 2L;
                        if (l_826)
                            break;
                        g_466 = 0x80ED2A0CL;
                    }
                }
                if (g_166)
                    break;
                if ((g_765 = ((-1L) ^ ((!(((safe_sub_func_uint32_t_u_u(0xCF775939L, (safe_add_func_int32_t_s_s(((p_7 ^ 0UL) > 0xEA9CEB2EL), (p_7 > (0xBD95L || (((((l_463 , ((p_9 = ((l_836--) ^ (safe_rshift_func_uint8_t_u_s((l_463 = 0xA9L), p_11)))) && p_8)) < (-7L)) | g_246) ^ p_11) , l_653))))))) != g_240) > 0xF459A42D45ED98E5LL)) & 1UL))))
                {
                    float l_851 = 0x2.C981E5p-29;
                    int32_t l_865 = 0x879A02EDL;
                    l_445 ^= (g_466 = (safe_sub_func_int8_t_s_s((((safe_div_func_uint16_t_u_u((safe_mul_func_int8_t_s_s(((((p_7 | l_708) == (safe_mul_func_uint16_t_u_u((safe_rshift_func_int8_t_s_s((p_8 < ((g_223 & ((safe_mod_func_uint16_t_u_u((safe_rshift_func_uint16_t_u_s((safe_sub_func_uint64_t_u_u(p_9, (((((safe_sub_func_uint16_t_u_u(((l_419 = g_131) != (l_654 = 0x37L)), p_8)) == (safe_lshift_func_int16_t_s_s((((safe_sub_func_uint32_t_u_u(((((safe_unary_minus_func_uint8_t_u((((g_621 ^ g_628) , (-1L)) != p_9))) && l_420) , 0xCBB3539DL) ^ g_134), g_241)) >= l_653) || p_11), 15))) ^ 1UL) <= g_241) ^ g_260))), p_8)), p_7)) >= l_865)) ^ 0x34CEL)), l_865)), g_222))) <= g_240) , p_9), 251UL)), g_373)) , 0x75310015L) , p_11), 2L)));
                    for (g_260 = 0; (g_260 < (-15)); --g_260)
                    {
                        if (g_129)
                            break;
                        if (g_58)
                            break;
                    }
                }
                else
                {
                    for (g_240 = (-16); (g_240 < (-14)); ++g_240)
                    {
                        return l_445;
                    }
                    if ((l_463 = ((safe_div_func_uint32_t_u_u((~(safe_div_func_int64_t_s_s(((safe_unary_minus_func_uint32_t_u((0L & p_10))) ^ l_419), (safe_add_func_int64_t_s_s(((safe_add_func_int32_t_s_s(((safe_sub_func_int32_t_s_s(((safe_mul_func_int8_t_s_s((l_459 >= (p_9 = (g_765 = (safe_rshift_func_uint16_t_u_s(((~(safe_mod_func_int32_t_s_s((safe_mul_func_uint16_t_u_u(g_58, (((safe_mul_func_uint8_t_u_u(g_373, p_7)) || (safe_rshift_func_int16_t_s_u(g_650, 1))) > 4UL))), g_3))) , p_10), g_765))))), 255UL)) < l_836), (-7L))) | l_764), 4294967286UL)) < 0UL), 1L))))), l_420)) ^ p_8)))
                    {
                        uint32_t l_896 = 0xB51DFA58L;
                        --l_896;
                        if (g_660)
                            break;
                    }
                    else
                    {
                        g_135 |= (safe_unary_minus_func_uint64_t_u(g_130));
                    }
                    l_654 &= (safe_unary_minus_func_uint32_t_u(0x78D74DEBL));
                }
            }
            g_910--;
        }
    }
    else
    {
        uint64_t l_922 = 18446744073709551611UL;
        int32_t l_932 = 8L;
        g_222 |= (safe_div_func_int64_t_s_s(((safe_sub_func_uint32_t_u_u(g_236, ((l_902 = (safe_div_func_uint64_t_u_u(l_902, ((((((safe_mul_func_uint16_t_u_u((!(l_922 ^= (l_420 = 0xF8L))), ((p_10 <= ((safe_rshift_func_int16_t_s_s(0x870EL, (safe_div_func_uint8_t_u_u((+0xC5L), ((g_903 < ((g_686 && ((safe_add_func_int64_t_s_s((safe_sub_func_uint8_t_u_u((((((g_466 = l_932) & (-1L)) || 0x1CE4E6A6L) == 4294967295UL) < g_933), 0xF9L)), p_7)) & p_11)) >= l_546)) && g_26))))) ^ (-1L))) & g_243))) , p_7) <= (-0x5.6p-1)) != 0x8.Ap-1) <= l_932) , 0xB658DFE1B8627D01LL)))) > (-1L)))) > 65527UL), g_243));
        l_420 = ((p_7 >= (safe_sub_func_float_f_f((l_445 = l_922), (-g_371)))) <= ((g_659 != (g_944 = ((safe_add_func_float_f_f(g_482, (safe_mul_func_float_f_f(g_904, ((l_943 = (g_164 = ((safe_mul_func_float_f_f(g_686, l_932)) == p_11))) <= g_130))))) <= 0xE.4DF2FBp-56))) != p_8));
        l_932 |= (g_542 , p_8);
    }
    g_466 ^= (l_902 |= 0x526E6F4BL);
    return g_945;
}
float func_12(int16_t p_13, uint8_t p_14, int16_t p_15, int32_t p_16, int64_t p_17)
{
    int32_t l_261 = 0xB206E1C7L;
    int32_t l_262 = 8L;
    int32_t l_273 = (-8L);
    int32_t l_384 = 0xED334360L;
    int64_t l_389 = 0L;
    int8_t l_397 = 0x17L;
    int64_t l_402 = 0x63AC0A0C228B3F62LL;
    uint16_t l_403 = 0xE7CDL;
    if (((l_261 || (l_262 = (g_260 , g_241))) && (safe_add_func_uint8_t_u_u((safe_lshift_func_uint16_t_u_s(p_14, 13)), ((((safe_mul_func_int8_t_s_s((g_156 == (l_273 = ((g_129 == 0xB0956CD0C483BAE3LL) != (l_262 = (safe_lshift_func_uint8_t_u_u(5UL, p_14)))))), l_261)) & 1L) , 0xCD47L) , p_14)))))
    {
        int16_t l_282 = 0xC3E7L;
        int64_t l_286 = 0x2743BDEAF15A9D2CLL;
        int32_t l_291 = 0x4AB9F6C5L;
        for (g_224 = 0; (g_224 == 11); g_224 = safe_add_func_int64_t_s_s(g_224, 5))
        {
            uint8_t l_292 = 254UL;
            int32_t l_293 = 0x4324DB4BL;
            l_273 = ((l_292 = (((((safe_mod_func_uint16_t_u_u(l_273, (safe_lshift_func_int16_t_s_s((safe_rshift_func_uint16_t_u_u(l_282, (((0x5BL & (l_291 |= (safe_add_func_int8_t_s_s((l_282 != (g_290 = (((~(l_262 &= (g_208 = (((l_286 >= (((!p_14) && 255UL) <= ((((safe_sub_func_uint16_t_u_u(65530UL, (-1L))) , g_131) & p_15) >= 0L))) <= p_14) | p_16)))) != g_166) >= 0xEB66L))), p_13)))) , 0xAF039434L) | 1UL))), 6)))) , g_58) <= p_13) >= 0x0.032834p-20) > g_156)) != l_282);
            l_293 = g_55;
        }
    }
    else
    {
        uint16_t l_297 = 0xCCD6L;
        int32_t l_332 = 0x9696E75FL;
        uint8_t l_333 = 8UL;
        uint64_t l_362 = 7UL;
        int32_t l_363 = 1L;
        for (g_224 = 0; (g_224 <= 3); g_224++)
        {
            int32_t l_296 = 0L;
            int32_t l_331 = (-8L);
            l_297--;
            l_333 = ((((safe_mod_func_int16_t_s_s((safe_lshift_func_uint8_t_u_s((safe_add_func_uint8_t_u_u((safe_add_func_uint32_t_u_u((safe_mod_func_uint64_t_u_u(((safe_div_func_int16_t_s_s(((l_296 >= (safe_add_func_uint32_t_u_u((((safe_mul_func_uint8_t_u_u((safe_mod_func_int64_t_s_s((p_15 , ((safe_rshift_func_uint16_t_u_s(g_241, 9)) < (((safe_mod_func_uint64_t_u_u(((safe_mul_func_float_f_f((g_26 , (safe_sub_func_float_f_f((!((g_164 = (g_131 < (l_332 = (l_331 = ((0x0.0E7A82p-2 >= (safe_sub_func_float_f_f(g_243, (g_166 <= (safe_mul_func_float_f_f((l_296 == g_156), l_262)))))) == 0x7.7E7D22p-94))))) < 0x6.B0FEA9p+12)), g_243))), l_296)) , 0UL), l_296)) == g_240) > 251UL))), p_16)), p_17)) < l_262) || 0L), 0xF0A7BC6AL))) ^ g_222), g_236)) , g_209), p_15)), 4294967287UL)), 0x36L)), 7)), g_208)) ^ p_16) || l_297) && 0x428253F6F1915A3ELL);
            l_296 &= (((safe_rshift_func_uint16_t_u_u((safe_mod_func_int32_t_s_s((safe_div_func_int32_t_s_s(0xEDB8BE2EL, (((1L < (~p_16)) , ((safe_add_func_int8_t_s_s((l_332 , p_14), ((safe_div_func_uint8_t_u_u((safe_mod_func_uint16_t_u_u((safe_add_func_uint16_t_u_u((safe_unary_minus_func_int32_t_s((((1UL >= (safe_mod_func_uint16_t_u_u((0x9AL ^ (((safe_mul_func_uint8_t_u_u((safe_mod_func_uint8_t_u_u(((safe_mul_func_int16_t_s_s((((safe_sub_func_float_f_f((((safe_mul_func_uint16_t_u_u((p_14 <= g_3), 0xAEE3L)) , p_13) < g_26), 0x7.Dp+1)) > g_223) , 0x3A3CL), 0xD63BL)) & p_16), (-5L))), 7UL)) , 18446744073709551614UL) != l_297)), l_297))) == p_15) || g_236))), l_332)), g_26)), l_362)) < 2L))) && g_209)) || 6L))), g_26)), 12)) , 0x59E35A50L) & p_14);
        }
        g_364++;
        l_332 = (((safe_mul_func_uint8_t_u_u((safe_rshift_func_uint8_t_u_s(l_262, ((++g_373) || (l_273 = 0xE862D50DL)))), (((safe_lshift_func_uint8_t_u_s((l_332 == ((-4L) && 0xEB25A575AA0C160ELL)), (g_246 , ((safe_mod_func_uint32_t_u_u((((safe_mul_func_float_f_f((safe_add_func_float_f_f((-0x1.0p-1), l_362)), ((l_384 = ((((-0x1.1p-1) <= g_371) == 0x1.0p+1) == (-0x1.3p-1))) == g_240))) , 0L) != 0xE95A311BL), p_17)) | l_261)))) || l_333) && g_224))) , g_223) <= 1L);
    }
    l_384 = (((((((((safe_lshift_func_uint8_t_u_s(g_156, 2)) ^ ((safe_mod_func_int64_t_s_s((l_389 == ((l_403 = ((~((((safe_mod_func_int8_t_s_s((safe_mod_func_int8_t_s_s(p_14, (((safe_rshift_func_uint16_t_u_s((l_273 = (l_397 & 0x34BBL)), 3)) > 0x4CL) || ((l_262 |= (safe_rshift_func_uint8_t_u_u(((safe_div_func_uint32_t_u_u((((-9L) != l_384) != l_273), p_15)) , 0x26L), 2))) && 0x32L)))), g_3)) != 0xFD7DL) & 1UL) == p_16)) && l_402)) || 0UL)), 0xFFD95556C42D9E71LL)) & 0UL)) == l_389) < l_397) >= p_16) != g_222) , g_222) <= 0xE.AB5212p-12) <= g_222);
    return p_13;
}
uint8_t func_18(uint64_t p_19, uint16_t p_20, uint64_t p_21, int32_t p_22, uint32_t p_23)
{
    uint16_t l_35 = 1UL;
    int32_t l_40 = (-1L);
    int32_t l_56 = (-1L);
    int32_t l_57 = (-1L);
    int32_t l_239 = 0x5138A19FL;
    if ((((((safe_lshift_func_int16_t_s_u((safe_rshift_func_int8_t_s_s(p_20, (l_35 && ((g_58 = ((l_35 , (l_57 = (safe_mod_func_uint16_t_u_u((safe_mul_func_uint16_t_u_u(((((l_40 &= l_35) , (65535UL <= ((p_20 , (l_56 |= ((safe_mul_func_uint8_t_u_u((safe_rshift_func_uint8_t_u_s(g_26, 1)), (safe_sub_func_uint64_t_u_u(g_26, (func_47(func_51((l_40 = 18446744073709551611UL), l_35, g_3), p_20, p_21) != l_35))))) , p_19))) < l_35))) || 0x27L) > p_21), 0UL)), 0xEDA1L)))) >= (-6L))) ^ g_26)))), p_22)) , p_23) <= l_35) < g_26) , 0x6AC1DEA9L))
    {
        uint16_t l_61 = 5UL;
        uint32_t l_62 = 0x52D86A02L;
        int32_t l_225 = 0x1CDAEA04L;
        l_225 = (p_20 == (0x0.8p-1 <= ((safe_sub_func_uint8_t_u_u(func_47((p_21 == l_61), l_62, (!(((safe_unary_minus_func_int32_t_s((func_65(func_51(p_20, (l_57 = (l_40 = ((safe_sub_func_int64_t_s_s(func_51(l_40, l_62, g_3), p_21)) , l_40))), p_21)) & g_224))) != g_224) >= g_224))), 0L)) , g_222)));
    }
    else
    {
        int16_t l_230 = 0xBEE3L;
        int32_t l_232 = 0xFED350F4L;
        int32_t l_233 = (-1L);
        int32_t l_234 = 0x8AE19F66L;
        int32_t l_237 = 0xCEBAA7D4L;
        int32_t l_238 = 0x7AF752ECL;
        for (g_26 = 0; (g_26 != 5); g_26 = safe_add_func_uint32_t_u_u(g_26, 5))
        {
            int32_t l_231 = 0x4132071FL;
            int32_t l_235 = 0x76ED2DD3L;
            int32_t l_242 = (-3L);
            g_134 = p_19;
            l_239 = ((safe_rshift_func_int16_t_s_u(((g_129 = p_19) <= (g_243--)), 11)) || (((((--g_246) && (safe_lshift_func_int8_t_s_s(((safe_mod_func_int64_t_s_s(((-6L) == (((safe_sub_func_int64_t_s_s(((p_22 <= ((((safe_add_func_uint32_t_u_u((safe_rshift_func_int8_t_s_s(p_23, (g_131 < 0x09L))), (((+(l_239 ^ ((0x1BL == 0x2BL) == p_22))) == l_235) , p_22))) , 0xD4L) , g_26) != g_222)) , l_233), g_223)) <= 0x4EL) > p_20)), 0x1AD5033BB9946DB0LL)) >= 0UL), 0))) != 0L) , l_230) <= p_19));
        }
        return g_236;
    }
    g_260 = (g_208 |= (0xC796L || l_35));
    return l_57;
}
int8_t func_47(int8_t p_48, int32_t p_49, uint64_t p_50)
{
    return p_49;
}
int8_t func_51(uint64_t p_52, int64_t p_53, int8_t p_54)
{
    g_55 |= 0L;
    return p_52;
}
const uint16_t func_65(uint16_t p_66)
{
    uint8_t l_191 = 0x56L;
    int32_t l_192 = (-2L);
    int32_t l_193 = 0L;
    g_26 = g_55;
    l_193 &= (safe_sub_func_int16_t_s_s(func_47(func_71(g_55), ((l_192 &= (safe_sub_func_int64_t_s_s((safe_sub_func_int64_t_s_s(((safe_add_func_int16_t_s_s(0x7B5BL, (+(((safe_lshift_func_uint16_t_u_u((((safe_rshift_func_uint16_t_u_s(g_26, 0)) > (((g_26 >= 3UL) , (g_26 , (safe_add_func_uint64_t_u_u(0xA630FA3D1AAD7911LL, (((0xB.29B62Cp+9 < p_66) , 0xBCL) | 254UL))))) <= g_26)) ^ g_26), 9)) == g_26) & p_66)))) , l_191), l_191)), l_191))) | l_191), l_191), l_191));
    l_192 |= 0xD26D99E8L;
    g_222 = (safe_rshift_func_uint16_t_u_u((g_223 &= (safe_mul_func_uint8_t_u_u((safe_div_func_uint64_t_u_u((p_66 , ((((safe_add_func_uint16_t_u_u((((((safe_mod_func_uint16_t_u_u((safe_sub_func_int8_t_s_s((safe_add_func_uint16_t_u_u(8UL, ((-8L) & (l_191 , (0xB4F4L < (--g_209)))))), ((l_192 | (g_208 = ((safe_lshift_func_uint8_t_u_s(p_66, 2)) , ((safe_rshift_func_uint8_t_u_u((safe_sub_func_uint8_t_u_u((((safe_lshift_func_uint8_t_u_u((safe_mul_func_uint16_t_u_u(l_192, p_66)), 4)) > 0x78AD59A9L) == 0x27L), (-10L))), p_66)) && g_166)))) | g_156))), g_3)) , g_166) > l_191) > l_191) > g_222), p_66)) >= 18446744073709551606UL) && g_129) != p_66)), g_58)), p_66))), 2));
    return p_66;
}
int8_t func_71(uint8_t p_72)
{
    uint32_t l_73 = 0x4D024BFCL;
    int32_t l_74 = (-1L);
    int32_t l_174 = 2L;
    int32_t l_175 = 0x005AE1FFL;
    l_74 = l_73;
    l_175 = (0x1.Bp-1 >= (safe_mul_func_float_f_f((((safe_div_func_float_f_f(((safe_sub_func_int64_t_s_s((safe_add_func_uint64_t_u_u(1UL, (l_174 ^= (((safe_add_func_uint32_t_u_u((func_47((safe_div_func_uint32_t_u_u((func_87(((func_51((p_72 <= (safe_sub_func_int8_t_s_s(((l_74 = (((0xD959FC89503A5A14LL != (p_72 & l_74)) & g_3) ^ g_26)) == 0UL), g_55))), p_72, g_55) , 0x010CA1D2L) , p_72), p_72) >= l_73), 0xD78DB7E0L)), p_72, g_26) , l_74), 3L)) ^ l_73) | g_26)))), g_26)) , g_135), p_72)) == p_72) == g_26), 0x2.FE3867p+92)));
    return p_72;
}
uint32_t func_87(int32_t p_88, uint8_t p_89)
{
    uint8_t l_94 = 9UL;
    int32_t l_123 = 0x42A635BDL;
    int64_t l_124 = (-5L);
    int32_t l_125 = 5L;
    int32_t l_126 = 5L;
    int32_t l_127 = (-1L);
    float l_165 = 0x4.7CD207p+79;
    int32_t l_167 = 4L;
    int32_t l_168 = 0x737D7061L;
    int32_t l_169 = 0x3FF4847CL;
    g_58 = g_58;
    g_135 = (g_134 = (safe_div_func_float_f_f(((l_94 , l_94) == ((safe_div_func_float_f_f(g_58, ((safe_mul_func_float_f_f((safe_div_func_float_f_f(func_101((p_88 || 0xEBC4L), (safe_rshift_func_uint16_t_u_s((safe_div_func_int16_t_s_s(((-9L) != (((safe_sub_func_int32_t_s_s(((safe_mod_func_int32_t_s_s((l_127 = (safe_rshift_func_int8_t_s_u((safe_sub_func_uint16_t_u_u((safe_unary_minus_func_uint16_t_u((((l_125 = (0x7A7A01C1L | (!((l_124 = (l_123 = (safe_div_func_uint32_t_u_u((g_55 >= ((p_89 = l_94) > p_88)), g_58)))) || l_123)))) || l_126) < p_88))), l_94)), g_26))), g_26)) , 0x11122A84L), g_58)) , l_125) > p_88)), p_88)), 10)), g_58, p_88, l_126), 0x1.6p+1)), g_55)) <= l_126))) < p_88)), 0x1.9p+1)));
    l_169 = (l_168 = ((l_167 = (safe_sub_func_uint8_t_u_u((g_166 = (safe_add_func_uint8_t_u_u((l_125 = (safe_sub_func_int32_t_s_s((safe_lshift_func_uint8_t_u_u((l_127 = ((safe_sub_func_uint32_t_u_u((safe_rshift_func_uint8_t_u_s((safe_rshift_func_int16_t_s_u((safe_div_func_int64_t_s_s((l_125 || (((g_130 , (safe_sub_func_int16_t_s_s((0UL >= (safe_lshift_func_uint16_t_u_s((g_156 |= 0xA02CL), 7))), 0x59DBL))) & ((safe_mul_func_int16_t_s_s(((safe_mod_func_uint8_t_u_u((((g_26 <= 0x3.E4BC46p+48) , (l_123 = (((g_55 = ((safe_div_func_int8_t_s_s(((0L && ((+p_88) > g_26)) & 18446744073709551608UL), p_89)) , 0xEAL)) ^ g_134) | l_127))) == g_135), l_125)) , g_55), p_89)) , 0x3FACB5C8L)) | 0xCC8C39940FB084A9LL)), g_134)), 13)), l_124)), p_89)) != 0x21L)), p_88)), 1L))), g_135))), 0xC2L))) <= l_94));
    l_127 = (safe_div_func_int16_t_s_s((safe_mul_func_int8_t_s_s((l_167 = (g_134 = g_134)), 0x40L)), l_169));
    return g_156;
}
float func_101(const int8_t p_102, int8_t p_103, int32_t p_104, uint32_t p_105, uint32_t p_106)
{
    const uint8_t l_128 = 254UL;
    g_3 = l_128;
    p_105 = ((l_128 , p_104) ^ 0x1620D8A88EB8B4D8LL);
    g_129 = p_106;
    --g_131;
    return p_106;
}
int main (void)
{
    int print_hash_value = 0;
    platform_main_begin();
    crc32_gentab();
    func_1();
    transparent_crc(g_3, print_hash_value);
    transparent_crc(g_26, print_hash_value);
    transparent_crc(g_55, print_hash_value);
    transparent_crc(g_58, print_hash_value);
    transparent_crc(g_129, print_hash_value);
    transparent_crc(g_130, print_hash_value);
    transparent_crc(g_131, print_hash_value);
    transparent_crc(g_134, print_hash_value);
    transparent_crc(g_135, print_hash_value);
    transparent_crc(g_156, print_hash_value);
    
    transparent_crc(g_166, print_hash_value);
    transparent_crc(g_208, print_hash_value);
    transparent_crc(g_209, print_hash_value);
    transparent_crc(g_222, print_hash_value);
    transparent_crc(g_223, print_hash_value);
    transparent_crc(g_224, print_hash_value);
    transparent_crc(g_236, print_hash_value);
    transparent_crc(g_240, print_hash_value);
    transparent_crc(g_241, print_hash_value);
    transparent_crc(g_243, print_hash_value);
    transparent_crc(g_246, print_hash_value);
    transparent_crc(g_260, print_hash_value);
    transparent_crc(g_290, print_hash_value);
    transparent_crc(g_364, print_hash_value);
    transparent_crc(g_371, print_hash_value);
    transparent_crc(g_372, print_hash_value);
    transparent_crc(g_373, print_hash_value);
    transparent_crc(g_466, print_hash_value);
    transparent_crc(g_482, print_hash_value);
    transparent_crc(g_542, print_hash_value);
    transparent_crc(g_621, print_hash_value);
    transparent_crc(g_628, print_hash_value);
    
    transparent_crc(g_650, print_hash_value);
    transparent_crc(g_655, print_hash_value);
    transparent_crc(g_659, print_hash_value);
    transparent_crc(g_660, print_hash_value);
    transparent_crc(g_686, print_hash_value);
    transparent_crc(g_765, print_hash_value);
    transparent_crc(g_781, print_hash_value);
    transparent_crc(g_903, print_hash_value);
    transparent_crc(g_904, print_hash_value);
    transparent_crc(g_905, print_hash_value);
    transparent_crc(g_910, print_hash_value);
    transparent_crc(g_933, print_hash_value);
    transparent_crc(g_944, print_hash_value);
    transparent_crc(g_945, print_hash_value);
    transparent_crc(g_946, print_hash_value);
    platform_main_end(crc32_context ^ 0xFFFFFFFFUL, print_hash_value);
    return (unsigned char)(crc32_context);
}
