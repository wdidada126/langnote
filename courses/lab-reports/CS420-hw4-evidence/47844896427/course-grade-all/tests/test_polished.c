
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

uint32_t g_8 = 0xB1891F78L;
int32_t g_20 = 0x8AFC1DA7L;
uint64_t g_41 = 0UL;
float g_72 = 0x8.4p+1;
uint32_t g_80 = 0UL;
float g_118 = 0x7.8p-1;
int64_t g_120 = 0x08E63FEEA102A83CLL;
int32_t g_129 = 0xB9F09720L;
uint32_t g_148 = 9UL;
float g_152 = 0x9.16956Dp+59;
int8_t g_153 = 0x27L;
float g_195 = 0x6.BF143Ap-95;
uint8_t g_227 = 0UL;
uint8_t g_234 = 0x4AL;
uint32_t g_239 = 0x5A925287L;
float g_260 = 0xC.61388Ap+4;
int64_t g_261 = 0xAC2E06E0E4DEADDELL;
int16_t g_264 = 0x064EL;
int8_t g_319 = 0xB4L;
uint32_t g_330 = 4294967291UL;
float g_348 = 0xA.5CF373p-3;
int32_t g_354 = 4L;
uint16_t g_355 = 0xDCDCL;
int64_t g_360 = 0L;
int32_t g_389 = (-1L);
int32_t g_448 = (-10L);
uint8_t g_449 = 0x35L;
float g_454 = (-0x3.0p+1);
uint32_t g_485 = 4UL;
uint16_t g_519 = 65535UL;
int32_t g_567 = (-5L);
int16_t g_568 = 0xCE7AL;
int16_t g_569 = (-2L);
int64_t g_571 = 0x5F46D186151A2CABLL;
uint32_t g_572 = 4294967291UL;
int16_t g_586 = 0L;
uint16_t g_588 = 0x5F1CL;
uint16_t g_599 = 0xA436L;
int8_t g_650 = 0x92L;
uint32_t g_655 = 0xD0B66EABL;
uint32_t g_659 = 0x1A6C58D8L;
int64_t g_710 = 0x3B7725D2CF9C3683LL;
uint8_t g_760 = 0xB7L;
uint8_t g_787 = 0x10L;
uint16_t g_811 = 0x504CL;
uint64_t g_935 = 3UL;
uint32_t g_997 = 0UL;
int32_t g_1033 = 0x12857D88L;
int16_t g_1034 = (-1L);
uint32_t g_1035 = 0UL;
int8_t g_1070 = 0x41L;
int16_t g_1071 = 0xA437L;
uint16_t g_1072 = 0x32A2L;
int64_t g_1081 = 1L;
uint64_t g_1082 = 3UL;
uint16_t g_1118 = 0xFF9EL;
uint8_t g_1135 = 255UL;
uint32_t g_1200 = 3UL;
uint16_t g_1216 = 65530UL;
int32_t g_1254 = (-1L);
int16_t g_1274 = 1L;
uint64_t g_1340 = 0UL;
int32_t g_1486 = 0L;
int8_t g_1487 = (-1L);
int16_t g_1488 = 0x3D7EL;
float g_1492 = 0x5.96F758p-48;
uint64_t g_1494 = 9UL;
int8_t g_1523 = 0x4DL;
float g_1524 = 0xF.BAB487p-49;
uint32_t g_1534 = 0xDD86396EL;
uint16_t g_1537 = 0xCC0EL;
int32_t g_1540 = 0xC1845580L;
int64_t g_1719 = 0x49D14806D911630ALL;
uint64_t g_1722 = 0UL;
uint16_t g_1764 = 1UL;
const uint32_t g_1853 = 0UL;
int8_t g_1894 = (-1L);
uint32_t g_1895 = 0x261B4907L;
uint16_t g_1913 = 0x7A6BL;
int64_t g_1949 = 0x75389E40D9BE157DLL;
float g_1951 = 0xB.1BADFBp-83;
int32_t g_1953 = 0x76CD793EL;
uint64_t g_1958 = 0x4BA22A86B8F25345LL;
uint32_t g_2014 = 0xB95002EBL;
uint16_t g_2040 = 0UL;
int32_t g_2061 = 0xC201193AL;
uint32_t g_2134 = 0x36DF2CE0L;
int64_t g_2161 = 1L;
int16_t g_2177 = 0x9D18L;
uint8_t g_2178 = 0x18L;
int32_t g_2230 = (-3L);
uint64_t g_2232 = 0xC7C08D71C44FC771LL;
int8_t g_2305 = (-1L);
uint8_t g_2327 = 0xACL;
const int32_t g_2366 = (-5L);
uint8_t g_2376 = 251UL;
float g_2402 = 0x9.0p-1;
const uint32_t g_2505 = 0xB504DA95L;
uint16_t g_2570 = 4UL;
int16_t g_2678 = 0L;
uint32_t g_2679 = 0x42518AADL;
int16_t g_2780 = 0xE33BL;
float g_2803 = (-0x1.7p-1);
int16_t g_2814 = 0x3490L;
uint32_t g_2815 = 4294967286UL;
int64_t g_2837 = 0xF9CD0CD85DE45069LL;
uint32_t g_2838 = 0x42F09839L;
int16_t g_2866 = 1L;
float g_2867 = (-0x1.Ep-1);
int32_t g_2869 = 0xF75F65EEL;
uint8_t g_2870 = 255UL;
uint32_t g_2972 = 0x7C409AD9L;
int32_t func_1(void);
int8_t func_4(int32_t p_5, const int8_t p_6, int8_t p_7);
uint16_t func_11(const uint32_t p_12, float p_13, uint16_t p_14);
float func_29(uint32_t p_30);
float func_34(uint8_t p_35, uint64_t p_36, int64_t p_37, uint32_t p_38);
int8_t func_44(uint8_t p_45, int8_t p_46, uint32_t p_47, uint16_t p_48, uint16_t p_49);
int16_t func_60(float p_61, uint32_t p_62, uint32_t p_63);
int32_t func_67(uint8_t p_68, int32_t p_69, int32_t p_70, uint16_t p_71);
uint16_t func_76(uint32_t p_77);
int8_t func_85(int32_t p_86, const uint32_t p_87, int8_t p_88, uint16_t p_89, uint8_t p_90);
int32_t func_1(void)
{
    int8_t l_19 = 0x40L;
    int32_t l_31 = 1L;
    int32_t l_1541 = 0xD71885C4L;
    int32_t l_1542 = 1L;
    uint32_t l_1543 = 0xCC459659L;
    uint16_t l_1544 = 0UL;
    uint16_t l_2758 = 65529UL;
    uint64_t l_2796 = 18446744073709551615UL;
    int32_t l_2808 = (-1L);
    int32_t l_2809 = 1L;
    int64_t l_2813 = 0x7BEC516155D3E26CLL;
    uint32_t l_2849 = 4294967289UL;
    int32_t l_2864 = 0x596C9015L;
    uint8_t l_2876 = 255UL;
    uint8_t l_2973 = 7UL;
    if (((safe_sub_func_int8_t_s_s((g_1894 = func_4(g_8, (safe_sub_func_uint8_t_u_u(g_8, (0x21DFL < func_11((l_1542 = (((safe_mul_func_int16_t_s_s(0x3809L, ((safe_add_func_int8_t_s_s(l_19, (g_20 = 0xA6L))) > (l_19 && (safe_mul_func_int16_t_s_s((g_8 | (safe_mul_func_int16_t_s_s(((((l_1541 = ((safe_div_func_float_f_f((safe_sub_func_float_f_f((func_29(l_31) <= g_567), g_586)), (-0x1.Bp-1))) < g_1488)) != g_1488) , l_1542) < l_1542), l_1542))), l_1543)))))) >= 18446744073709551606UL) >= g_710)), l_1544, g_1254)))), g_586)), 1L)) || l_31))
    {
        uint8_t l_2781 = 0x71L;
        int32_t l_2788 = (-7L);
        uint32_t l_2793 = 1UL;
        int32_t l_2794 = 0xFB765622L;
        uint64_t l_2828 = 0xCBE43304EF37A6FFLL;
        uint16_t l_2896 = 0UL;
        for (g_2161 = (-22); (g_2161 >= (-11)); g_2161 = safe_add_func_int16_t_s_s(g_2161, 5))
        {
            uint64_t l_2774 = 0x1445C9068470CB49LL;
            int32_t l_2775 = (-2L);
            int32_t l_2776 = (-10L);
            int8_t l_2777 = 0x55L;
            int32_t l_2778 = 0x91DB5D0EL;
            int32_t l_2779 = 0xE0A496C3L;
            uint16_t l_2795 = 0UL;
            uint32_t l_2829 = 1UL;
            int16_t l_2830 = 0x63B6L;
            int64_t l_2865 = 1L;
            uint32_t l_2873 = 0x62D156D6L;
            ++l_2758;
            if (((((safe_rshift_func_int16_t_s_u(g_1488, (safe_sub_func_int32_t_s_s(((((g_1118 || (+(safe_div_func_int8_t_s_s(((((safe_rshift_func_uint16_t_u_u(((safe_mod_func_uint8_t_u_u(((safe_mul_func_int8_t_s_s(l_1541, (l_1543 ^ (l_2774 = 0xA43B9B63L)))) , (--l_2781)), (safe_rshift_func_uint8_t_u_u((l_2788 = (l_2793 = ((g_319 |= l_19) && (((safe_rshift_func_uint8_t_u_u(l_2788, (((safe_lshift_func_int8_t_s_s((g_2230 = (safe_mod_func_uint16_t_u_u(g_710, l_2788))), 2)) && l_2777) && g_1949))) != 0x9A328345A3846348LL) ^ l_1543)))), g_760)))) <= g_1035), l_2794)) || g_2327) & l_2795) & g_586), g_148)))) <= 0x1DD5886652A6C079LL) && l_2796) , 1L), l_2794)))) <= g_2177) , g_8) != 0x1C5DL))
            {
                uint32_t l_2797 = 0xC7B14D06L;
                int32_t l_2798 = 0x828B2ABEL;
                int32_t l_2810 = 0xA37297D7L;
                int32_t l_2811 = 0xF40CDD14L;
                int32_t l_2812 = 1L;
                g_1951 = (-0x9.Bp+1);
                l_2797 &= g_568;
                l_2798 = l_2797;
                l_2810 = (l_2794 &= ((-7L) | (safe_mod_func_int32_t_s_s((safe_sub_func_uint8_t_u_u(g_1082, ((((((((l_1544 < ((0x69L & (safe_add_func_uint8_t_u_u(l_2781, (l_2811 |= (1UL == (((safe_lshift_func_uint16_t_u_s((((++g_2815) , (((l_2829 |= ((((l_2778 = (((l_1544 && (((safe_rshift_func_int8_t_s_u((safe_sub_func_uint8_t_u_u(((!(+((safe_div_func_int64_t_s_s(((safe_div_func_int8_t_s_s(g_1523, (g_650 , 255UL))) , 0L), g_1200)) , 0UL))) & l_2781), l_1543)), g_448)) ^ 0x63L) , l_2828)) , g_1034) , l_2808)) == 0x5A17L) == 0UL) >= g_1534)) < 0x4EL) & g_1494)) || g_319), g_239)) || 0xC5L) != l_2779)))))) <= g_2230)) , l_2829) ^ l_2830) && 0UL) ^ g_568) || g_2678) , l_1542) <= l_2781))), 7UL))));
            }
            else
            {
                float l_2835 = 0xF.A28D7Ap+67;
                int32_t l_2836 = 0xC307811BL;
                int32_t l_2868 = 4L;
                for (g_586 = 16; (g_586 != (-10)); g_586--)
                {
                    for (g_448 = 0; (g_448 != (-17)); --g_448)
                    {
                        if (l_31)
                            break;
                        g_2838--;
                        g_2014 ^= g_659;
                    }
                }
                for (g_1719 = (-6); (g_1719 < 27); g_1719++)
                {
                    return g_1033;
                }
                l_2794 = (l_2836 & g_2040);
                g_2867 = (safe_div_func_float_f_f((safe_add_func_float_f_f(((safe_div_func_float_f_f(l_2849, (g_2230 = l_2775))) > ((safe_mul_func_float_f_f((safe_div_func_float_f_f((safe_add_func_float_f_f((0x8.005CD0p-16 == l_2793), (safe_div_func_float_f_f((safe_add_func_float_f_f(((g_152 = (safe_div_func_float_f_f((l_2830 > ((g_129 | (safe_mod_func_uint16_t_u_u((((((((l_2774 || 0x6BF8F95FL) <= ((++g_2870) | ((g_1953 && l_2781) , g_2177))) > l_2873) , (-0x8.7p+1)) , 0xE0A7L) != l_2864) || l_19), g_2866))) , g_2232)), (-0x8.2p+1)))) == g_239), l_2836)), l_2868)))), (-0x1.Ap-1))), 0xD.FDD21Dp-65)) == l_2793)), l_2774)), g_354));
            }
        }
        for (g_1071 = 19; (g_1071 > (-22)); g_1071 = safe_sub_func_uint16_t_u_u(g_1071, 5))
        {
            g_389 = ((-4L) == l_2876);
        }
        g_448 = ((g_1953 &= (safe_lshift_func_uint16_t_u_u((g_389 = (((((g_1486 & l_2788) == l_2813) || (safe_lshift_func_uint16_t_u_u((safe_mul_func_int16_t_s_s(l_1543, (l_2896 = ((g_1200 &= (safe_unary_minus_func_int64_t_s((safe_mul_func_uint8_t_u_u((safe_mul_func_uint8_t_u_u(((0x57DCL != 0L) > ((l_2788 = (safe_mod_func_uint64_t_u_u((safe_lshift_func_uint8_t_u_s(((safe_sub_func_int64_t_s_s((g_2838 = (254UL & (safe_lshift_func_int8_t_s_s(0x74L, ((g_599 != 0x073B390755B74296LL) != l_1541))))), 0x02582CADF3D65AB7LL)) < l_2808), 4)), l_2794))) , 0UL)), 0xAFL)), 0L))))) | l_1543)))), 4))) && 0x27L) || 2UL)), g_41))) && g_1071);
        for (l_31 = (-5); (l_31 != 10); l_31++)
        {
            int64_t l_2899 = 0x176D5D5927F3D6A2LL;
            l_2899 = 6L;
        }
    }
    else
    {
        int16_t l_2902 = (-1L);
        int32_t l_2912 = 0x42F13731L;
        const int64_t l_2943 = 0x37B2261E3B7DC723LL;
        int32_t l_2944 = 0x5A3D8992L;
        l_1541 &= (((g_355 & (safe_div_func_int64_t_s_s((g_2134 ^ g_2134), l_2902))) && (~((g_1118 != ((g_2837 & (((!(l_1544 != (l_2902 ^ (l_2912 = ((safe_unary_minus_func_uint32_t_u((safe_div_func_int32_t_s_s(((l_1542 |= ((g_129 <= 0x8.3p-1) , l_2902)) , l_2902), (-5L))))) == l_2902))))) , l_2902) <= 0L)) ^ 0L)) != (-5L)))) & g_1118);
        g_710 = g_710;
        g_2134 = ((safe_sub_func_int32_t_s_s(((g_80 = (0UL & (safe_mul_func_uint16_t_u_u((safe_mod_func_uint64_t_u_u((l_2944 |= (safe_mod_func_int64_t_s_s((((((safe_div_func_int64_t_s_s((((safe_add_func_int16_t_s_s(g_1722, ((safe_mul_func_int16_t_s_s(l_2796, l_2758)) < (((safe_sub_func_uint64_t_u_u(((l_2912 = ((((-1L) >= ((safe_lshift_func_uint8_t_u_s(((l_2758 , (safe_sub_func_uint32_t_u_u(g_354, (safe_add_func_uint64_t_u_u(((((safe_div_func_uint32_t_u_u((safe_sub_func_int8_t_s_s((-1L), ((((((g_2815 = (safe_mul_func_int8_t_s_s(((l_2808 |= l_2813) , (-1L)), l_1544))) || 5UL) > l_2912) > l_2902) > 0UL) <= g_650))), g_1540)) != g_2230) && l_2808) && l_2943), l_2902))))) && 0xB2B467CAAE6F9E8FLL), 6)) || g_120)) <= 0L) == 0x378858DAL)) >= g_2178), 0x862EBCBB2E6806EALL)) >= 8L) , g_1534)))) , g_1082) <= 1L), g_153)) | 65535UL) == l_2943) <= l_2943) | 0xFFF2DC16L), g_2327))), (-1L))), g_567)))) & l_2758), 0UL)) & 4294967294UL);
    }
    l_1541 = (((safe_lshift_func_uint16_t_u_s(((((safe_div_func_float_f_f(((l_2808 = ((safe_div_func_float_f_f((safe_sub_func_float_f_f((safe_sub_func_float_f_f(g_1853, ((safe_sub_func_float_f_f((g_355 = g_1216), ((g_1895 <= ((safe_div_func_float_f_f(((safe_sub_func_float_f_f((safe_mul_func_float_f_f((safe_sub_func_float_f_f(g_2178, ((l_1542 = ((0x15CD897EL & (!l_1544)) != g_2232)) , (safe_mul_func_float_f_f((l_2809 = l_1541), (g_118 = (((safe_sub_func_float_f_f((safe_mul_func_float_f_f((g_2972 < g_1072), g_787)), g_348)) < 0x2.AA0D33p+71) >= g_1894))))))), g_650)), l_1543)) > l_31), 0x1.1p+1)) > l_2973)) <= 0x8.Dp-1))) != 0xA.4FA3CCp-65))), 0x7.D91B75p-91)), 0x6.68B402p-57)) != l_1541)) < l_2973), 0xF.B0A243p-0)) , 0x47L) ^ l_2849) == g_148), 9)) | 9L) && l_2849);
    return g_2678;
}
int8_t func_4(int32_t p_5, const int8_t p_6, int8_t p_7)
{
    int8_t l_1570 = 0x1FL;
    int32_t l_1595 = 0L;
    float l_1596 = 0x7.9F9A3Ep-89;
    int32_t l_1597 = 1L;
    int32_t l_1598 = 1L;
    int64_t l_1599 = (-10L);
    float l_1634 = 0x8.645140p+23;
    uint32_t l_1713 = 18446744073709551607UL;
    int32_t l_1948 = 0x0BB0CC5FL;
    int32_t l_1950 = 0xBF974B3CL;
    int32_t l_1952 = 0x98AA6758L;
    int32_t l_1954 = 0xEE6B0226L;
    int32_t l_1955 = 0x762CAFD2L;
    int32_t l_1956 = 0L;
    int32_t l_1957 = 0xFA4AB662L;
    uint32_t l_1969 = 0xB7878EFFL;
    uint32_t l_2076 = 4294967295UL;
    int16_t l_2105 = 0L;
    uint8_t l_2116 = 1UL;
    int32_t l_2133 = 0xDF2DB464L;
    uint32_t l_2246 = 2UL;
    int16_t l_2326 = (-1L);
    int32_t l_2368 = 9L;
    uint8_t l_2437 = 0xB7L;
    uint32_t l_2544 = 4UL;
    float l_2654 = 0x0.3p+1;
    int8_t l_2663 = 0x40L;
    int64_t l_2672 = 0xD31011CCE0F45650LL;
    uint32_t l_2738 = 4294967295UL;
    const int8_t l_2755 = 5L;
    l_1598 = (safe_div_func_float_f_f((((safe_sub_func_uint8_t_u_u((p_5 = (((((safe_div_func_uint32_t_u_u(((l_1570 = 0x2664FCFFL) , ((l_1597 &= (safe_mod_func_uint8_t_u_u((safe_sub_func_int32_t_s_s(((((safe_mul_func_uint8_t_u_u((g_1540 &= g_20), ((safe_div_func_int64_t_s_s((safe_div_func_int64_t_s_s(((l_1595 &= (((-1L) | g_599) , ((safe_div_func_int32_t_s_s(l_1570, p_5)) != (safe_mul_func_uint8_t_u_u((~(safe_lshift_func_int8_t_s_s(((((~(((safe_lshift_func_uint8_t_u_s(0x01L, l_1570)) != (safe_div_func_int32_t_s_s(((((g_1254 ^ 0x9BDCL) > 3L) , l_1570) && (-8L)), g_1537))) ^ (-1L))) , 0x095B2F23L) , 0xB9EF91C5F3F5D5D4LL) >= 7L), 1))), g_519))))) <= 0UL), 7UL)), g_389)) & g_567))) | g_1072) && 1UL) > 1UL), (-7L))), g_129))) | l_1570)), p_5)) | p_6) , g_935) || g_355) | g_1070)), l_1598)) , l_1598) == l_1598), l_1599));
    for (g_655 = (-20); (g_655 >= 19); g_655 = safe_add_func_int8_t_s_s(g_655, 9))
    {
        int8_t l_1608 = 0xD3L;
        uint32_t l_1609 = 0x826FDA5AL;
        int32_t l_1614 = 0x647569BBL;
        int32_t l_1645 = 0x6FC5BA9CL;
        uint64_t l_1666 = 0x63E428B9DC473F47LL;
        int32_t l_1667 = (-1L);
        int32_t l_1718 = 0xEC6A7586L;
        int32_t l_1720 = 1L;
        int32_t l_1721 = (-1L);
        const float l_1850 = 0x5.259049p-72;
        int16_t l_1874 = 0xFAD0L;
        l_1614 = (g_1488 > (safe_add_func_float_f_f((safe_mul_func_float_f_f((safe_div_func_float_f_f((((l_1608 , g_572) > l_1609) , l_1609), (g_1216 >= ((0L || (safe_mul_func_int8_t_s_s((safe_lshift_func_int8_t_s_u(((p_7 >= p_7) != 8UL), 6)), l_1599))) , p_6)))), p_7)), (-0x1.0p+1))));
        if (((safe_mul_func_int8_t_s_s((p_7 |= l_1570), l_1609)) , (l_1645 &= (((safe_add_func_float_f_f((safe_div_func_float_f_f(((safe_add_func_uint16_t_u_u(g_1486, ((!l_1595) , (g_448 &= (p_5 = (((safe_mod_func_uint16_t_u_u((p_7 , ((safe_div_func_uint64_t_u_u(((safe_mod_func_int32_t_s_s((safe_rshift_func_int8_t_s_s((((safe_lshift_func_uint16_t_u_s(((l_1614 < (0L || ((safe_lshift_func_int8_t_s_u(0x2EL, (safe_lshift_func_uint8_t_u_u(((safe_rshift_func_uint8_t_u_u(((safe_lshift_func_int8_t_s_u(((safe_mod_func_int8_t_s_s((((g_389 = ((l_1614 , 18446744073709551615UL) == l_1595)) > p_7) > l_1608), p_7)) != l_1570), 7)) && l_1608), 3)) , 0x8AL), 0)))) | g_485))) & 6UL), l_1570)) ^ 0x11DCL) , 0x39L), p_5)), p_5)) <= p_5), g_787)) || p_7)), g_1118)) && 0xDEF3FE89B185F46DLL) | 0x6D7AL)))))) , g_572), p_6)), 0x0.E5D13Dp-61)) , p_7) <= l_1614))))
        {
            uint64_t l_1648 = 0x075AB0032031EBE0LL;
            int32_t l_1651 = (-8L);
            l_1614 = ((safe_sub_func_int8_t_s_s(((l_1648 == (safe_mul_func_int8_t_s_s((p_7 , (l_1651 = g_20)), (safe_mod_func_uint16_t_u_u(g_8, (g_389 = ((safe_unary_minus_func_uint32_t_u((safe_lshift_func_uint8_t_u_u((((safe_add_func_int16_t_s_s((((safe_lshift_func_uint16_t_u_u(g_360, 12)) < ((safe_rshift_func_int8_t_s_u(((safe_mod_func_uint8_t_u_u(((l_1645 , l_1597) != (((l_1609 != (~g_586)) >= g_1254) , p_7)), 1L)) != 0xB6FAB79AFAA91F86LL), 7)) || g_80)) || 0L), p_7)) > p_6) , 0xE7L), 1)))) || g_20))))))) ^ p_6), l_1666)) || l_1597);
            g_389 = 0x1A9A4064L;
            if (l_1667)
                continue;
            for (l_1614 = 0; (l_1614 > 13); ++l_1614)
            {
                int64_t l_1685 = 0xAD5D3B93B65C5482LL;
                int32_t l_1712 = 0L;
                int64_t l_1745 = 0xE8CD3FA82720902ALL;
                l_1595 = (g_72 = (safe_mul_func_float_f_f((safe_add_func_float_f_f((safe_sub_func_float_f_f(((-((safe_add_func_float_f_f((((0xB1E8D3CF9A234535LL && (safe_mod_func_uint16_t_u_u((safe_lshift_func_int16_t_s_s(g_330, (g_120 |= l_1685))), 0x9915L))) ^ (p_7 < (g_360 != ((((safe_sub_func_float_f_f(((l_1685 != l_1598) <= (((safe_mul_func_float_f_f(((p_7 , g_20) > 0x6.9p-1), p_7)) >= g_1523) < (-0x6.Ep+1))), 0x4.8B3D2Ap-36)) == g_1494) , p_6) >= p_7)))) , p_7), 0x1.53136Fp+16)) == (-0x7.9p+1))) == p_6), 0x0.Ap-1)), g_1540)), 0x0.56DBFBp+31)));
                for (g_935 = 0; (g_935 != 23); ++g_935)
                {
                    uint16_t l_1708 = 0xA0CAL;
                    int32_t l_1711 = (-1L);
                    l_1597 = (g_1487 >= ((~p_6) , (0xAA6AL || ((safe_div_func_uint32_t_u_u((g_448 &= (((0x7DBCL ^ ((!g_129) , ((!(safe_mod_func_int32_t_s_s((safe_mod_func_uint16_t_u_u((g_148 > ((g_485 &= (safe_sub_func_int8_t_s_s(g_148, (p_5 = (g_389 = (((safe_rshift_func_int8_t_s_u(((safe_unary_minus_func_int64_t_s(l_1648)) == (safe_mul_func_int8_t_s_s((0L ^ p_5), 0x84L))), g_650)) , (-4L)) == 246UL)))))) ^ p_6)), 65535UL)), l_1570))) && p_5))) , p_5) > p_7)), (-1L))) , 1UL))));
                    ++l_1708;
                    --l_1713;
                    for (g_41 = 0; (g_41 < 47); ++g_41)
                    {
                        float l_1741 = 0xF.D339D5p+7;
                        int32_t l_1744 = 3L;
                        g_1722++;
                        l_1745 |= (((((safe_lshift_func_uint16_t_u_u(((((g_389 = ((safe_lshift_func_uint16_t_u_s((!(safe_add_func_uint64_t_u_u((((p_5 = (safe_add_func_int32_t_s_s(((!((((1UL == (safe_div_func_uint8_t_u_u((g_448 = (g_787 , ((safe_lshift_func_int8_t_s_s(0xDEL, 4)) & ((safe_div_func_uint64_t_u_u(g_1070, (((p_5 != g_519) ^ (l_1651 = ((safe_mod_func_uint64_t_u_u(g_129, g_760)) != (0xF9F0F551F301FCD2LL <= 0x7629F1F05C975674LL)))) | g_148))) , l_1597)))), g_811))) & p_5) < l_1744) ^ l_1711)) & p_6), 0x8E8930E5L))) , l_1713) && p_7), g_1071))), 3)) >= p_7)) < g_586) , p_5) ^ l_1711), g_655)) , 0x95L) | l_1614) || 0xC3L) <= l_1685);
                        l_1712 |= p_7;
                    }
                }
                p_5 = 0xADD10C44L;
            }
        }
        else
        {
            int32_t l_1759 = 0x4CBA9C82L;
            uint32_t l_1809 = 0UL;
            int8_t l_1871 = 0L;
            uint32_t l_1916 = 0x934651D8L;
            if (((safe_rshift_func_uint8_t_u_u(0xE2L, ((0x1FF1DF4F1DD5631FLL < ((~(g_389 = (p_5 < (safe_sub_func_uint8_t_u_u((g_1494 && (safe_div_func_int16_t_s_s((((((g_448 , g_1492) == (safe_mul_func_float_f_f(((safe_sub_func_float_f_f(((g_348 = (g_72 = ((0x0.4p+1 > 0xD.9FCCE5p-70) < (l_1759 = (safe_div_func_float_f_f(0xE.785DB7p+38, 0xA.96C4E9p+36)))))) == p_5), l_1667)) , 0x1.1D9046p+95), 0xE.436B62p+87))) != 0x0.Dp+1) <= p_6) , p_6), l_1614))), 0x2EL))))) <= g_1486)) != g_485))) || 0x1C8E1F36L))
            {
                uint8_t l_1760 = 8UL;
                int32_t l_1761 = 0L;
                int32_t l_1762 = 0L;
                int32_t l_1763 = 0L;
                l_1720 = (-0x2.Cp-1);
                l_1761 = l_1760;
                --g_1764;
            }
            else
            {
                l_1759 |= ((-1L) & 247UL);
                for (g_448 = 0; (g_448 != 24); g_448++)
                {
                    g_1492 = g_152;
                }
                for (g_1540 = 14; (g_1540 > (-14)); g_1540 = safe_sub_func_int64_t_s_s(g_1540, 6))
                {
                    float l_1771 = 0x0.Ep+1;
                    p_5 = 1L;
                    g_454 = l_1771;
                }
                g_599 = g_599;
            }
            for (g_354 = 0; (g_354 < (-15)); --g_354)
            {
                int16_t l_1795 = 0x27EAL;
                int32_t l_1812 = 1L;
                int32_t l_1851 = 3L;
                l_1795 = ((safe_div_func_uint8_t_u_u((g_1540 = (safe_add_func_int64_t_s_s((safe_lshift_func_int8_t_s_u((safe_mul_func_int8_t_s_s((p_7 = 0L), ((!g_355) || (safe_add_func_int8_t_s_s((((g_389 & (-2L)) | l_1759) < (((safe_div_func_int16_t_s_s(p_5, (safe_div_func_uint64_t_u_u((safe_div_func_int64_t_s_s((g_20 = (safe_sub_func_int64_t_s_s((((safe_rshift_func_uint16_t_u_s(g_330, 7)) > (g_569 |= (-9L))) , p_6), l_1721))), g_935)), p_6)))) ^ p_6) > 0xA3L)), 0x4EL))))), 4)), g_1254))), 0x83L)) && 6UL);
                for (l_1720 = 2; (l_1720 == 7); l_1720 = safe_add_func_uint8_t_u_u(l_1720, 6))
                {
                    uint16_t l_1852 = 0x8544L;
                    int32_t l_1854 = 1L;
                    int32_t l_1855 = 0L;
                    int32_t l_1911 = 0xDE334A24L;
                    int32_t l_1912 = (-7L);
                    p_5 = (safe_add_func_uint16_t_u_u((p_7 != (safe_rshift_func_uint16_t_u_u(g_319, (safe_sub_func_uint16_t_u_u(p_7, (safe_mul_func_uint8_t_u_u(((((safe_mul_func_int8_t_s_s(((safe_unary_minus_func_uint8_t_u((l_1809 | ((l_1595 = 0L) < (safe_div_func_uint32_t_u_u((l_1713 != ((g_1719 && ((((g_1534 && (((p_5 < g_80) , p_6) || p_5)) >= l_1598) > l_1795) , g_650)) , 0x7396L)), 0xDB144776L)))))) != g_153), g_1540)) & g_1071) & p_7) , g_20), 0UL))))))), g_448));
                    if (((l_1812 |= p_7) || (((safe_add_func_uint32_t_u_u((safe_mul_func_uint16_t_u_u(0xF7EBL, ((safe_mul_func_uint8_t_u_u(((((g_20 = ((((safe_lshift_func_uint8_t_u_u((safe_add_func_uint8_t_u_u((((p_5 = ((g_389 |= ((((((((l_1851 = ((safe_add_func_float_f_f((((g_1216 > (-(l_1597 = l_1809))) != (safe_sub_func_float_f_f((!(+(safe_div_func_float_f_f((safe_add_func_float_f_f(((l_1812 = ((l_1759 = ((((-0x1.Ep+1) == ((safe_mul_func_float_f_f((p_5 != (((safe_mul_func_float_f_f(((safe_rshift_func_int16_t_s_s((safe_lshift_func_uint8_t_u_u(((p_6 > (safe_rshift_func_int16_t_s_s((((safe_mul_func_int8_t_s_s(((g_760 == (safe_rshift_func_int8_t_s_u(((((p_6 == p_7) || 0UL) , 0x1ECCL) > p_7), g_319))) < l_1812), 3L)) ^ p_7) || l_1713), 0))) <= 0xFED2L), g_567)), p_6)) , 0xE.2524A2p+84), l_1645)) >= 0x4.650CABp+26) < 0x7.A9249Dp-31)), p_7)) == l_1713)) >= 0x4.9p+1) != g_1118)) >= l_1850)) >= 0x2.Cp-1), l_1809)), (-0x1.5p+1))))), 0x5.F5D888p+74))) != (-0x5.8p-1)), g_153)) >= 0x9.4p+1)) , l_1721) & 0xEA7664ABL) | g_1118) > l_1852) <= p_6) ^ 0x96L) == l_1852)) > g_354)) <= 0x073C85E4L) < l_1614), 0L)), l_1713)) ^ p_7) && p_5) < p_6)) || g_1853) && 8UL) | g_153), g_1853)) < l_1809))), g_1488)) || g_227) < (-4L))))
                    {
                        uint16_t l_1856 = 0x1128L;
                        l_1856--;
                        p_5 = (g_710 ^ (g_1487 == (0x86L <= l_1856)));
                    }
                    else
                    {
                        uint8_t l_1863 = 0x26L;
                        int32_t l_1868 = (-5L);
                        const int32_t l_1885 = 0xB778887DL;
                        uint8_t l_1910 = 1UL;
                        l_1855 = 0x8.557109p-34;
                        g_1540 &= (safe_add_func_uint64_t_u_u(g_389, (0x78441BC5BF682E14LL || (((safe_div_func_uint8_t_u_u(((((++l_1863) || (safe_lshift_func_int8_t_s_s(((l_1868 = 1L) <= (safe_rshift_func_int8_t_s_s(l_1871, 3))), (((safe_rshift_func_int16_t_s_s(g_760, l_1874)) && l_1852) | ((safe_rshift_func_uint16_t_u_u((safe_div_func_int8_t_s_s((safe_div_func_int8_t_s_s(((g_20 = (g_448 = (((((l_1645 = g_710) >= (safe_div_func_float_f_f((safe_add_func_float_f_f(g_261, g_568)), g_195))) > g_195) <= 0x1.38EEE3p-71) , l_1854))) == p_7), g_568)), 0x47L)), l_1851)) | g_1033))))) | p_5) , 0xEDL), 0xD0L)) , p_7) <= l_1885))));
                        l_1759 = ((1UL > ((((g_569 != (g_20 = (l_1721 |= (g_153 >= ((safe_add_func_uint64_t_u_u((safe_rshift_func_int8_t_s_u((-2L), ((((safe_mul_func_uint16_t_u_u(((p_5 = (((l_1868 = ((--g_1895) < (((((safe_lshift_func_uint8_t_u_s((p_7 && (safe_mod_func_uint32_t_u_u(l_1885, (safe_rshift_func_uint8_t_u_s((p_5 | ((!(((safe_div_func_uint8_t_u_u(1UL, (~(((safe_sub_func_int64_t_s_s(((l_1852 == 0xE397CB8E130556C6LL) , (-1L)), 0UL)) , 0xB2884254L) & l_1910)))) == 0xB573B1A7A975ABF8LL) == l_1666)) >= p_6)), p_6))))), g_655)) , p_6) < p_5) != l_1874) == l_1608))) >= 1UL) != (-9L))) , g_1071), g_567)) && p_7) == p_7) && p_6))), l_1871)) & 0L))))) >= 18446744073709551611UL) || g_330) || 0x0DL)) ^ p_7);
                        l_1855 = (-2L);
                    }
                    ++g_1913;
                    return g_997;
                }
                if (l_1721)
                    continue;
                l_1916++;
            }
        }
        g_485 = (((p_5 ^ (safe_add_func_uint64_t_u_u(((safe_sub_func_uint8_t_u_u((safe_sub_func_uint16_t_u_u((safe_mod_func_int64_t_s_s((g_80 , (safe_lshift_func_int16_t_s_s(((safe_lshift_func_uint8_t_u_s(0xCAL, 0)) == (safe_sub_func_uint64_t_u_u(0xCBA219A8AAB15750LL, p_5))), (((safe_add_func_int64_t_s_s(0xC6182630589908E8LL, 0x8EEF6DD5A809D33DLL)) | ((safe_mul_func_int8_t_s_s(0x38L, ((safe_div_func_int64_t_s_s((((!l_1597) | g_1274) && p_5), 0xFD0C3975A269809CLL)) , l_1718))) , l_1666)) | l_1595)))), 18446744073709551615UL)), 0x3C1AL)), p_6)) | 65535UL), g_519))) , 0x1E20L) & g_129);
    }
    if (((safe_rshift_func_uint16_t_u_s(g_389, (((((((safe_add_func_int8_t_s_s(((255UL | (safe_add_func_uint8_t_u_u(0xC1L, (safe_mod_func_int16_t_s_s(0x54E2L, (g_20 = ((--g_1958) | (g_1487 , l_1598)))))))) >= (l_1957 = p_5)), p_7)) >= ((safe_mul_func_uint8_t_u_u((l_1952 = (safe_mod_func_int32_t_s_s((((safe_mul_func_uint8_t_u_u((safe_mul_func_uint8_t_u_u((((--l_1969) , 0xCF4EL) < l_1948), p_6)), g_1072)) , g_571) >= g_1135), 0x19CBCFEDL))), p_7)) > p_7)) , l_1969) > 0x18L) > l_1713) , 1L) >= g_80))) | g_1071))
    {
        int32_t l_1984 = 1L;
        int32_t l_2115 = 0xECDFBCFEL;
        int32_t l_2119 = 0x6924D687L;
        g_1200 ^= (safe_sub_func_uint64_t_u_u((safe_mul_func_uint8_t_u_u(g_1488, 0UL)), (((safe_mul_func_int8_t_s_s(((safe_mul_func_uint8_t_u_u((0x1B3892E0L && 0x9246459FL), (safe_sub_func_uint16_t_u_u(0xB1BFL, (1L < (safe_rshift_func_int16_t_s_u(g_319, p_7))))))) ^ (l_1954 , p_7)), l_1984)) >= g_1537) | 0xC0L)));
        if ((0x8AL > (~(-3L))))
        {
            int64_t l_1986 = (-2L);
            l_1986 ^= g_234;
            return l_1984;
        }
        else
        {
            uint16_t l_2043 = 65526UL;
            uint64_t l_2117 = 0x1A3FEA474A96E79ALL;
            int32_t l_2129 = (-1L);
            int32_t l_2132 = 0x8B5A668FL;
            const uint32_t l_2149 = 0xF3000FD4L;
            int64_t l_2176 = 0xDAE6946773F3BCF5LL;
            for (g_1953 = 10; (g_1953 != 9); g_1953--)
            {
                const int64_t l_2008 = (-7L);
                int32_t l_2009 = 0xC5F42E74L;
                uint16_t l_2114 = 0xE0C5L;
                int32_t l_2120 = 0x5FAE70AEL;
                for (g_360 = 0; (g_360 == (-16)); --g_360)
                {
                    uint64_t l_2010 = 18446744073709551611UL;
                    int32_t l_2011 = 0x570E1FEDL;
                    int32_t l_2012 = 0x3BE6FE5FL;
                    int32_t l_2013 = (-5L);
                    uint8_t l_2060 = 0x52L;
                    p_5 &= ((+((safe_mul_func_int16_t_s_s(1L, 0xDDC2L)) & g_1494)) < (g_1540 = (safe_rshift_func_int8_t_s_s(((safe_lshift_func_int16_t_s_u(((safe_div_func_uint16_t_u_u(2UL, (((safe_lshift_func_uint16_t_u_s(g_1034, p_7)) || ((g_80 = (safe_sub_func_uint8_t_u_u((safe_mul_func_int16_t_s_s((l_2009 &= (g_148 & l_2008)), (l_2010 < l_2010))), l_1984))) <= g_1200)) , 0x10FDL))) < 8UL), 0)) <= g_1033), p_7))));
                    g_2014--;
                    for (g_129 = (-14); (g_129 == 16); ++g_129)
                    {
                        int8_t l_2039 = 0xA8L;
                        l_2011 = (safe_sub_func_int16_t_s_s(((((safe_lshift_func_int8_t_s_s((safe_sub_func_int16_t_s_s((g_20 &= (safe_lshift_func_int8_t_s_u((7L < 7L), 1))), g_2014)), (safe_rshift_func_int8_t_s_u((safe_mod_func_int8_t_s_s(((safe_mul_func_uint16_t_u_u((safe_add_func_int16_t_s_s(g_1033, p_6)), (l_1984 |= (((safe_unary_minus_func_int32_t_s((!((safe_add_func_int64_t_s_s(l_2039, (g_80 & (l_1570 || (l_1957 && g_8))))) | g_811)))) || g_2040) ^ g_389)))) != p_7), g_1200)), p_7)))) >= g_1540) != g_1135) && 0xB5D42381L), (-1L)));
                        g_2061 |= (safe_add_func_uint16_t_u_u(((((l_2043 ^= g_129) < ((~(safe_mod_func_uint32_t_u_u(((+(((((safe_unary_minus_func_int64_t_s(((((p_7 &= p_6) || g_1118) , ((safe_mod_func_int16_t_s_s((l_2011 = (safe_mul_func_uint8_t_u_u((((!(g_449 , (safe_div_func_uint64_t_u_u((safe_mul_func_uint16_t_u_u(p_5, (g_1254 > (((g_80 , g_997) , (safe_add_func_int8_t_s_s(g_1035, p_7))) == 0xE2DCF0FFF439AA53LL)))), g_1070)))) || p_5) | l_2060), 0xFCL))), 65529UL)) <= l_1950)) == p_6))) <= 0x9DL) <= g_120) != g_1719) >= l_2039)) || p_7), g_519))) , l_2010)) , 0x12306F6E8109A055LL) == 0UL), (-8L)));
                        l_1984 = (safe_div_func_uint16_t_u_u(l_1984, (((3L | ((g_997 = (safe_rshift_func_uint16_t_u_s(l_1969, 5))) & ((((((safe_rshift_func_uint8_t_u_s(((0x67L < (safe_mod_func_uint8_t_u_u((safe_mod_func_uint32_t_u_u(g_1274, ((safe_div_func_uint32_t_u_u((((safe_div_func_uint8_t_u_u(l_2076, 0x2AL)) < p_6) >= ((safe_lshift_func_int16_t_s_u((g_1135 , g_1894), 13)) <= l_2013)), g_1035)) & l_2011))), l_1984))) || p_6), 1)) <= l_2039) | 0x31L) & 0xF2L) <= g_1035) || g_1894))) >= 0x8BL) , l_1969)));
                    }
                }
                for (g_1534 = 5; (g_1534 > 33); ++g_1534)
                {
                    const uint16_t l_2118 = 0x3DA9L;
                    l_2120 &= (((safe_mod_func_int8_t_s_s((l_2009 = (safe_add_func_uint16_t_u_u((safe_div_func_uint8_t_u_u(((safe_lshift_func_uint16_t_u_u(((((((g_1033 = ((p_6 && ((safe_sub_func_uint32_t_u_u(l_1984, (safe_mul_func_int16_t_s_s((l_2117 = (((safe_rshift_func_uint16_t_u_s(((((((safe_add_func_uint8_t_u_u(((((((safe_add_func_uint16_t_u_u(65535UL, (((l_2115 = ((g_1081 <= (safe_lshift_func_int8_t_s_s((0L > g_1072), 6))) , (safe_mul_func_int8_t_s_s((l_2114 = ((((safe_add_func_uint16_t_u_u((g_588 |= ((l_2105 , (safe_mod_func_uint32_t_u_u((safe_rshift_func_int8_t_s_u(((safe_div_func_int32_t_s_s(((safe_add_func_uint32_t_u_u(l_2043, g_760)) >= g_997), p_7)) >= g_568), 6)), g_120))) , 0x55B5L)), 0UL)) ^ p_6) , p_7) == 1L)), 0xE0L)))) >= l_1954) , p_6))) , 0x57B54D88L) && l_1599) ^ g_569) != 0xD5F1L) && 0x51A60D95L), 0x7BL)) , p_7) >= 0x9A26L) == 4UL) | 0x4772L) <= l_1948), 14)) && 0x7DL) <= l_2116)), l_2043)))) ^ g_572)) , g_1254)) || l_2118) || g_655) | 1UL) > 0xF1L) && l_2118), l_2119)) ^ p_6), p_7)), p_5))), l_2118)) < 1UL) > (-1L));
                    l_1956 ^= (1UL != l_2117);
                    if (l_2118)
                        break;
                    l_2132 = (((safe_sub_func_uint8_t_u_u((l_2009 && (safe_add_func_uint32_t_u_u(0x66AFA2C7L, (l_2043 & (((((safe_add_func_int8_t_s_s(((((safe_add_func_uint8_t_u_u(p_6, ((p_6 <= (l_1984 |= 1L)) != (l_2129 = p_5)))) || ((l_1984 = (g_1540 = ((safe_lshift_func_int8_t_s_s(l_2009, 0)) == l_2119))) , p_5)) , l_2118) > 0x99L), g_1033)) , p_6) ^ g_449) != g_2040) ^ g_80))))), l_2117)) < 0x05L) >= g_264);
                }
                g_2134++;
            }
            l_2115 = (safe_mul_func_float_f_f(l_2117, ((safe_add_func_float_f_f(((safe_mul_func_float_f_f((((l_1957 = g_152) != (safe_div_func_float_f_f(0x0.EBBBDDp+48, p_7))) <= (safe_div_func_float_f_f((l_2132 = (safe_sub_func_float_f_f(l_2149, (safe_mul_func_float_f_f((((safe_div_func_float_f_f(l_2129, ((((safe_sub_func_int8_t_s_s((l_1969 <= p_6), (((((((((safe_div_func_uint16_t_u_u((safe_mod_func_int32_t_s_s(((((((((+l_2129) , l_2119) , g_760) ^ p_5) != p_6) | l_2117) > l_1984) > l_1984), 0x372BC7E6L)), p_5)) & g_1895) > p_7) || l_2076) || g_997) || 0x3C95L) && 0x297800E7L) | p_6) == g_355))) | p_6) , g_129) , (-0x3.2p+1)))) < l_2129) < 0x0.3p+1), 0x9.35A9BBp+38))))), p_5))), l_1595)) < l_1598), g_1949)) <= g_2161)));
            for (g_1523 = 11; (g_1523 > (-14)); g_1523--)
            {
                int16_t l_2186 = (-1L);
                uint64_t l_2187 = 0xA5AB3F33B5AAA63ALL;
                p_5 &= ((safe_mod_func_uint32_t_u_u((l_2149 >= (safe_lshift_func_uint8_t_u_s((safe_mod_func_int32_t_s_s((safe_lshift_func_int16_t_s_s((((safe_mul_func_int8_t_s_s((safe_sub_func_uint64_t_u_u((0xBF5982C2L > (++g_2178)), (4UL >= 0x90DFL))), (safe_mul_func_uint16_t_u_u((safe_mul_func_int16_t_s_s((((((0x055185D745D4449FLL || l_1984) | ((safe_unary_minus_func_int64_t_s(g_80)) , g_148)) != (-4L)) , 1UL) == l_2043), g_1494)), g_261)))) && l_2186) & l_2186), l_2187)), 9UL)), g_650))), 0x206927BBL)) < l_2129);
            }
        }
        for (g_586 = 1; (g_586 <= 15); g_586 = safe_add_func_int8_t_s_s(g_586, 5))
        {
            l_1984 ^= 1L;
            return p_6;
        }
    }
    else
    {
        uint8_t l_2198 = 0x25L;
        int32_t l_2205 = 0xEF83EC95L;
        int8_t l_2208 = (-1L);
        uint32_t l_2268 = 4294967295UL;
        int32_t l_2367 = (-3L);
        int32_t l_2370 = (-5L);
        int32_t l_2371 = 0L;
        int32_t l_2372 = 0xF7582ED6L;
        int32_t l_2373 = 0xAE5A78FDL;
        int32_t l_2374 = 0xDC98D0FAL;
        int32_t l_2375 = 0L;
        int16_t l_2465 = 0L;
        uint32_t l_2545 = 0x21864749L;
        int8_t l_2551 = 0xE4L;
        const int8_t l_2611 = 0x27L;
        int8_t l_2662 = 0xB7L;
        int32_t l_2673 = 0xA6C41539L;
        int32_t l_2674 = 0x24F2B7D4L;
        int32_t l_2675 = 0L;
        int32_t l_2676 = 1L;
        int32_t l_2677 = 0x1C5E12EEL;
        const int32_t l_2704 = 8L;
        l_1948 = (((p_6 & (4294967290UL <= g_567)) >= ((p_7 >= (l_1597 ^= ((((safe_rshift_func_uint16_t_u_s((safe_rshift_func_int16_t_s_s(((p_6 == (safe_sub_func_uint32_t_u_u((safe_add_func_int8_t_s_s(1L, (l_1598 , l_1954))), (++l_2198)))) || ((((safe_div_func_uint8_t_u_u((safe_mul_func_int16_t_s_s(((p_5 ^= ((9L != l_2198) <= g_569)) >= 0L), (-1L))), 0xDBL)) <= 248UL) , g_389) >= g_1081)), p_6)), 4)) <= l_2205) == 0xE9E65400L) != 0UL))) && g_1340)) >= g_1894);
        if (((0xCAL || (safe_sub_func_int8_t_s_s((g_355 > 253UL), (((((g_1722 = g_1722) <= 9L) || l_2208) == (g_1953 > p_5)) , ((l_1954 = ((safe_div_func_uint32_t_u_u(1UL, 1UL)) < p_5)) > g_1082))))) , p_7))
        {
            return l_1950;
        }
        else
        {
            int16_t l_2225 = 3L;
            int32_t l_2229 = 0x7A3988BDL;
            int32_t l_2231 = 0x8C733DFCL;
            int32_t l_2401 = (-10L);
            uint32_t l_2417 = 0UL;
            const int32_t l_2438 = (-1L);
            float l_2506 = 0x5.71B1C3p+73;
            int32_t l_2541 = 0xF79C1026L;
            uint32_t l_2548 = 18446744073709551613UL;
            if (((l_1957 = (g_2134 = (safe_sub_func_uint8_t_u_u(g_588, g_1488)))) , (((p_6 & ((((safe_unary_minus_func_int16_t_s((safe_mod_func_uint8_t_u_u((safe_lshift_func_int8_t_s_u(g_1540, 1)), 0x79L)))) & (g_2061 = g_389)) >= (l_2205 = 0x05L)) , (((g_588 < ((safe_rshift_func_uint16_t_u_u((safe_mod_func_int8_t_s_s((((safe_mul_func_uint8_t_u_u((((safe_unary_minus_func_uint64_t_u((((l_2225 ^ 0x5C52L) | p_5) | (-1L)))) & 253UL) && l_2205), 0x87L)) < l_1598) >= 0UL), l_2225)), p_7)) & 9L)) & 0x8F6289482D571F17LL) && 3UL))) , g_2161) , 0L)))
            {
                float l_2226 = 0x9.1F934Ap-43;
                int32_t l_2227 = 0xC0CC8735L;
                int32_t l_2228 = 0x89FA8E40L;
                ++g_2232;
            }
            else
            {
                const uint32_t l_2257 = 6UL;
                int32_t l_2278 = 0x8813C5B9L;
                int32_t l_2336 = 0x4FB4A7DBL;
                int64_t l_2369 = 0x7D41CEBE9AE8926ELL;
                if (g_519)
                {
                    float l_2276 = (-0x1.Fp+1);
                    int32_t l_2277 = 0L;
                    int16_t l_2306 = (-1L);
                    if ((+(g_449 >= (((safe_div_func_uint16_t_u_u(((safe_add_func_int16_t_s_s((g_80 = (safe_mul_func_int8_t_s_s((g_129 , (safe_add_func_int8_t_s_s(0x5EL, ((((((safe_lshift_func_uint16_t_u_u((l_2246 = 65528UL), 0)) & (safe_div_func_uint16_t_u_u(((g_1033 || (g_1254 < (safe_mul_func_int8_t_s_s(g_997, p_5)))) <= (p_7 >= g_1949)), g_1082))) && l_2229) == p_6) , p_5) <= g_1071)))), g_1216))), 5L)) <= 0x86FFD821L), p_5)) || g_360) < 4294967295UL))))
                    {
                        l_2231 = ((((safe_sub_func_int8_t_s_s((((g_588 >= 0x6A6503EA590FDF58LL) ^ (safe_add_func_int8_t_s_s((((((g_80 = g_330) != g_319) > (safe_mod_func_uint64_t_u_u(1UL, l_2257))) <= (~(safe_lshift_func_int16_t_s_s((safe_sub_func_int16_t_s_s((p_5 , (g_354 = (safe_lshift_func_int8_t_s_s((safe_sub_func_int16_t_s_s((!0xF930B95EL), ((9L | g_8) > l_2257))), 5)))), g_1070)), p_7)))) & g_227), g_586))) < p_6), l_2268)) || p_5) , p_5) == l_2257);
                        g_1953 &= (p_5 > (p_5 <= (safe_sub_func_uint8_t_u_u((l_2257 == 0L), (safe_rshift_func_uint16_t_u_u(((g_997 = (safe_unary_minus_func_uint8_t_u((247UL & ((safe_sub_func_int32_t_s_s((((g_2230 = 0x38109646L) < g_1118) ^ l_2205), p_6)) , 7UL))))) >= p_7), 13))))));
                        return l_2277;
                    }
                    else
                    {
                        uint32_t l_2279 = 0x200F7D59L;
                        int32_t l_2310 = 0L;
                        --l_2279;
                        g_1070 = ((((-3L) == (((((p_6 || (safe_mod_func_int16_t_s_s((safe_sub_func_int32_t_s_s((((safe_unary_minus_func_int64_t_s(((safe_lshift_func_int16_t_s_u(0xDF22L, 2)) & ((l_2277 &= 4294967295UL) , ((+(safe_mod_func_int64_t_s_s(((((safe_sub_func_uint32_t_u_u((((l_1713 > (!((l_2225 && (safe_mul_func_int16_t_s_s(((((safe_mul_func_int16_t_s_s((safe_mul_func_uint16_t_u_u(g_2178, 1L)), (safe_lshift_func_uint16_t_u_u((safe_mul_func_uint8_t_u_u(((g_1540 = g_354) > p_5), l_2257)), 10)))) , l_2257) != g_239) , g_2014), 5UL))) <= p_5))) || l_2277) || g_354), p_7)) && p_5) < p_5) && l_2277), (-2L)))) >= p_5))))) || l_2277) , (-1L)), g_2305)), g_264))) , 65529UL) ^ 0xA4E3L) , g_1895) == g_1719)) ^ 0x946AL) , l_2208);
                        l_2205 = (((g_569 , g_118) == (l_2306 = (g_2161 <= p_7))) >= (-(p_6 , (safe_div_func_float_f_f(p_7, (l_2310 = l_2229))))));
                    }
                    for (g_997 = 0; (g_997 < 15); g_997 = safe_add_func_int32_t_s_s(g_997, 6))
                    {
                        uint32_t l_2313 = 18446744073709551615UL;
                        int32_t l_2337 = 0x3560EB3FL;
                        g_72 = ((0x0.7p+1 == (-0x7.6p+1)) > l_2313);
                        g_2327 = (l_1597 , (safe_add_func_int16_t_s_s(((safe_mod_func_int16_t_s_s(1L, (safe_mul_func_uint16_t_u_u((safe_add_func_int16_t_s_s((l_2277 &= l_2231), g_41)), (((((g_572 > 247UL) , (safe_add_func_int32_t_s_s((l_2326 |= ((safe_mul_func_int16_t_s_s(l_2205, (g_234 , 1L))) >= p_5)), g_1035))) , l_1950) != l_2306) < g_1953))))) , p_6), p_5)));
                        l_2336 &= (((safe_add_func_int8_t_s_s(l_1956, 0x37L)) == ((safe_div_func_int8_t_s_s((255UL != 0x51L), g_234)) > g_2327)) >= (safe_sub_func_int16_t_s_s(((((((p_7 <= (l_2278 <= (safe_rshift_func_int8_t_s_s(p_5, 1)))) >= (-2L)) ^ l_2246) >= 0x95L) > l_2198) | g_2305), 65535UL)));
                        l_2337 = g_1033;
                    }
                    l_2336 = ((safe_sub_func_uint32_t_u_u(p_7, (g_811 && (safe_rshift_func_uint8_t_u_s((safe_sub_func_uint16_t_u_u((g_1540 = (((safe_sub_func_uint16_t_u_u(((safe_mod_func_int8_t_s_s((g_1070 , (((safe_sub_func_uint32_t_u_u(g_330, (0x28F5F00ED658D543LL && (safe_div_func_int16_t_s_s((l_2278 < (safe_mod_func_uint8_t_u_u((((safe_mod_func_int8_t_s_s((((0L > ((g_811 , g_234) <= p_6)) & g_355) > g_1216), 0x1DL)) , l_2231) || 4294967289UL), (-1L)))), p_6))))) ^ g_1135) ^ 0x7EL)), 0x5DL)) >= 0xF600B900L), p_6)) != (-1L)) || 0x8220D930L)), p_6)), p_6))))) || 0xF8L);
                }
                else
                {
                    g_20 = ((safe_unary_minus_func_int16_t_s((safe_mod_func_int64_t_s_s((safe_rshift_func_uint8_t_u_s((0xB5A8B9AEA774F547LL == ((p_5 = (safe_div_func_uint64_t_u_u(l_2205, l_2208))) && l_2229)), ((((p_7 < (0L & (((+g_586) < (-1L)) == ((p_6 || 0UL) , 0xAE42L)))) , 0xE6L) && g_2366) == l_2205))), g_2040)))) < (-10L));
                    return p_7;
                }
                --g_2376;
            }
            if (l_1969)
            {
                uint32_t l_2399 = 0x6EB7E1D5L;
                int32_t l_2400 = (-1L);
                p_5 = ((safe_mod_func_int32_t_s_s(((-6L) & (l_2401 = (safe_sub_func_uint64_t_u_u(((safe_mul_func_int16_t_s_s(((!((l_2400 &= (l_2231 = (l_2205 ^= (l_2374 = ((p_5 >= (((safe_sub_func_int32_t_s_s((safe_lshift_func_uint16_t_u_s((+(safe_mod_func_int8_t_s_s(0xCFL, (safe_add_func_int16_t_s_s(0L, g_650))))), (l_2229 &= (0xAB59822720E07F16LL ^ ((p_6 > ((safe_div_func_uint32_t_u_u(g_1534, (~(+p_6)))) == l_2399)) > 1UL))))), g_2061)) >= l_2375) , g_1340)) || g_1035))))) || l_2205)) != p_6), p_5)) <= g_227), 0UL)))), 5L)) || l_2268);
                g_1540 ^= (p_6 >= (p_7 == (l_2370 || (g_448 &= ((safe_rshift_func_int16_t_s_u((0L || ((safe_mod_func_int64_t_s_s((safe_add_func_uint8_t_u_u((safe_mod_func_int8_t_s_s((((g_485 = (safe_lshift_func_int16_t_s_s((safe_lshift_func_int8_t_s_s(g_1764, 3)), 10))) ^ ((l_2400 = 0xAC36L) ^ (l_2205 >= ((l_2417 = ((0xBE51F95F3D934A3BLL != (safe_mod_func_int32_t_s_s((g_389 = (((((p_5 |= (g_20 = ((18446744073709551613UL == p_7) <= g_2230))) > 1L) >= 5L) , p_7) > 0x81448873L)), p_6))) > g_1722)) != 0xB7C5BC158556BA9ALL)))) , p_5), p_7)), l_2208)), g_572)) || 0x98B89A4FL)), 3)) > g_239)))));
            }
            else
            {
                int16_t l_2433 = 0xF744L;
                int32_t l_2441 = 0L;
                const uint16_t l_2558 = 0x9A39L;
                int8_t l_2586 = 0x7EL;
                int8_t l_2612 = (-6L);
                int32_t l_2613 = (-1L);
                if ((((l_1956 < (((p_5 || ((((safe_mul_func_uint16_t_u_u((safe_mod_func_uint32_t_u_u(((!(g_485 , (l_2231 |= (safe_sub_func_uint16_t_u_u((safe_unary_minus_func_int16_t_s(((0x7419EB4B043339F9LL | (0x30C5L <= (safe_lshift_func_uint8_t_u_s(((safe_add_func_int32_t_s_s((((!((safe_mul_func_uint8_t_u_u(((p_7 , (((p_5 = ((l_2401 = (l_2433 = p_7)) >= (!((safe_mod_func_uint64_t_u_u((((65526UL == l_2326) && g_1534) >= 0x7410B5D03AF6DE7ALL), g_1537)) , g_2161)))) && p_6) , p_5)) , 0UL), g_787)) < g_1523)) , (-1L)) < p_7), (-1L))) > p_6), l_2437)))) >= l_2229))), l_2438))))) | l_1597), 0x8A13DC61L)), l_2225)) , l_2438) ^ p_7) != 0x12L)) == 0x8733L) | p_6)) , 0x960583F103E623DBLL) || g_1958))
                {
                    return l_2205;
                }
                else
                {
                    uint32_t l_2442 = 0x80B04D9DL;
                    int32_t l_2456 = 0L;
                    int32_t l_2482 = 0x52DC7256L;
                    for (g_1071 = 0; (g_1071 != 0); g_1071 = safe_add_func_uint16_t_u_u(g_1071, 6))
                    {
                        l_2442++;
                    }
                    l_2229 ^= (((safe_mod_func_uint32_t_u_u((safe_unary_minus_func_int64_t_s((p_5 >= (0x7AL ^ ((((0L > (g_1953 <= ((safe_add_func_float_f_f((((((safe_rshift_func_uint8_t_u_u((safe_add_func_int16_t_s_s((((safe_mod_func_int32_t_s_s((p_5 | ((((l_2456 &= g_449) <= (safe_add_func_int16_t_s_s(((((safe_div_func_int32_t_s_s(((g_997 = (safe_mul_func_int16_t_s_s(0xD730L, g_355))) > 1UL), 0xAD6CAB13L)) & l_1597) , l_2371) || p_5), p_7))) <= 2UL) , g_655)), 0xAC089687L)) & l_2441) && 18446744073709551615UL), g_234)), p_6)) , g_354) != p_7) != l_2433) < p_6), l_2225)) , (-6L)))) && (-1L)) || 0xEEEDL) , (-10L)))))), p_5)) == 2UL) & l_2433);
                    if ((safe_rshift_func_int8_t_s_s(((g_1033 && ((((l_2465 <= ((safe_rshift_func_uint8_t_u_s((g_1895 || (l_2374 == (g_1488 = (g_569 ^= ((l_2482 ^= ((((safe_mod_func_int32_t_s_s((0L != (safe_mul_func_uint8_t_u_u((((0x1.9p-1 <= (safe_add_func_float_f_f(((((safe_mul_func_int16_t_s_s(((g_2061 = (p_5 |= (safe_mul_func_int16_t_s_s((0x3590L < (safe_lshift_func_uint8_t_u_u((safe_add_func_int8_t_s_s((((0xC7088724B0A2271BLL || (((p_7 , g_2327) >= l_2231) > 1UL)) ^ 0x3A6C02D0ACA3C766LL) , l_2375), p_7)), 0))), l_2371)))) ^ p_7), p_7)) > g_261) , 0UL) , l_2442), g_588))) != p_6) , 0x4EL), 255UL))), 0x1227660BL)) == l_2456) == 0xBF24EB05A988C669LL) == g_1081)) , 0xDD3CL))))), 2)) >= 1L)) != l_2133) <= g_1034) && 0xBE38L)) , l_2442), 2)))
                    {
                        int32_t l_2504 = 2L;
                        l_2482 &= (safe_mul_func_uint16_t_u_u(((safe_mod_func_int64_t_s_s((safe_unary_minus_func_int64_t_s((g_2230 |= (safe_lshift_func_uint16_t_u_u((safe_add_func_uint16_t_u_u(p_7, 0xF0C2L)), ((safe_rshift_func_uint16_t_u_s(((p_7 != g_1071) != (0xA247DF5BL != ((safe_div_func_int64_t_s_s((((safe_mod_func_int64_t_s_s((safe_div_func_int64_t_s_s(1L, ((((safe_mod_func_int16_t_s_s(0L, (((l_2205 = 0x3C6AL) , g_567) & l_2229))) > p_5) || p_6) & 0xC750A52AL))), l_2504)) ^ g_2177) & g_760), p_5)) > 0xB264L))), 6)) & g_2505)))))), p_7)) < g_572), l_2374));
                        g_454 = ((l_2368 = ((safe_sub_func_float_f_f((safe_sub_func_float_f_f((((safe_mul_func_float_f_f(((0x0371L != (safe_sub_func_uint8_t_u_u(l_2231, l_2504))) , (((((g_152 = (safe_add_func_float_f_f((l_2417 < (safe_mul_func_float_f_f(l_2231, (g_935 , ((safe_div_func_float_f_f((p_6 < ((g_1719 < 0x4.9p+1) >= 0x1.Ap+1)), 0x2.F632D5p+6)) != l_2504))))), 0x7.Ep-1))) < l_2268) == 0x1.Ep-1) <= 0xB.48539Ep+7) != p_7)), p_6)) == l_2482) >= g_1118), l_2504)), l_2225)) == l_2208)) == 0xB.24C694p+61);
                        l_2375 = ((l_2441 = (g_1540 = (l_2504 = ((safe_add_func_int16_t_s_s(1L, (((safe_rshift_func_int16_t_s_u((l_2433 & ((((l_2456 = (g_1722 >= ((safe_sub_func_float_f_f((safe_sub_func_float_f_f(((safe_mul_func_float_f_f((safe_add_func_float_f_f((safe_sub_func_float_f_f((g_348 = (safe_div_func_float_f_f((l_2401 = ((g_195 = (((safe_mul_func_float_f_f(g_80, ((((safe_mul_func_float_f_f(0x1.Ep-1, p_6)) == l_2541) <= (((l_2482 = (0x8.BDA846p-87 >= ((safe_add_func_uint64_t_u_u((((l_2417 , l_2417) && l_2225) >= p_7), l_2246)) , p_5))) < 0x1.1p+1) < 0x5.Ap-1)) >= p_6))) == p_6) != p_7)) , g_1200)), p_5))), 0x4.49F79Bp+29)), l_2544)), 0x1.Ap+1)) > p_7), p_7)), p_5)) >= l_2231))) <= p_6) < (-0x5.6p+1)) , 0x11F9L)), g_1537)) == p_7) , g_588))) == g_239)))) & 4294967295UL);
                    }
                    else
                    {
                        l_2545--;
                        return l_2548;
                    }
                }
                for (g_1216 = 0; (g_1216 >= 22); g_1216 = safe_add_func_uint32_t_u_u(g_1216, 5))
                {
                    l_1948 = l_2551;
                }
                if (l_2441)
                {
                    int8_t l_2559 = 0x1AL;
                    int32_t l_2560 = (-6L);
                    g_448 = 0x5F14F5D4L;
                    if (((p_5 == ((safe_lshift_func_int16_t_s_u((l_2560 = ((((l_2541 = (l_2231 = (safe_div_func_uint64_t_u_u((p_5 ^ l_2105), (safe_sub_func_uint8_t_u_u((g_1953 < l_2558), ((l_2559 <= ((l_1948 && p_6) , (g_80 = ((l_2401 = (l_2559 || (-10L))) & l_2558)))) && g_1033))))))) & p_6) ^ 0x3AC0C925956F9AD0LL) == l_2465)), p_7)) > l_2465)) && 0xB9L))
                    {
                        uint64_t l_2587 = 0x5327CF62068BA3CCLL;
                        g_118 = (safe_sub_func_float_f_f((l_2401 < (+p_7)), ((safe_mul_func_float_f_f(((safe_sub_func_float_f_f((safe_sub_func_float_f_f(((g_354 = ((((l_1598 ^= ((p_5 = (--g_2570)) != ((safe_mod_func_int8_t_s_s(((((((safe_mul_func_uint8_t_u_u((g_2402 , p_7), (safe_add_func_int16_t_s_s(((4294967295UL <= ((safe_mod_func_uint32_t_u_u((l_2587 ^= (((safe_unary_minus_func_int16_t_s(g_2230)) | (((safe_sub_func_int64_t_s_s(l_2433, (l_2586 = p_7))) < (l_2558 >= 0x59902896B0E25942LL)) & 0x69F52FB856726A75LL)) && 0xCEE98236L)), g_1534)) != g_1118)) <= 4294967289UL), g_1072)))) | (-1L)) < 0UL) && 0L) , p_6) >= 0xFE2BL), g_234)) <= 7L))) & l_2560) ^ l_2438) == p_7)) , g_519), l_2560)), p_7)) < 0x5.4FAB42p+30), g_655)) < l_2433)));
                        l_2441 = (p_5 |= g_1953);
                        l_2613 = (safe_mod_func_uint32_t_u_u((((safe_lshift_func_uint8_t_u_s((g_20 && (safe_unary_minus_func_uint64_t_u((safe_add_func_int64_t_s_s(((((safe_rshift_func_int8_t_s_s(0x08L, 5)) & (l_2225 != (((((safe_div_func_int8_t_s_s((safe_mul_func_int16_t_s_s(((safe_add_func_uint8_t_u_u(((l_2441 = ((((safe_rshift_func_int8_t_s_u((p_7 , ((safe_mod_func_uint32_t_u_u((safe_mul_func_int8_t_s_s(((l_2229 = g_485) & (l_2205 = 0x36E7E841L)), ((safe_add_func_uint32_t_u_u(l_2559, (((g_234 && (-3L)) ^ 0x01310D5A8411AA63LL) && g_1081))) ^ g_572))), 4294967291UL)) && 0x2ACAE3F408AFC1D4LL)), 5)) == 9UL) & 4294967295UL) && g_1764)) > l_2268), (-1L))) != l_2611), g_1722)), l_2612)) ^ g_1081) , p_6) , l_2587) | p_5))) == p_6) < 3L), 0L))))), p_5)) <= 0x5225DD064C8EC46FLL) == p_5), g_1523));
                    }
                    else
                    {
                        uint16_t l_2632 = 7UL;
                        int32_t l_2655 = 0x89E8B33AL;
                        g_1953 = (((0xA4D4A711F0E7534ELL != (l_2231 = (safe_mod_func_int32_t_s_s((((((safe_sub_func_int16_t_s_s((safe_div_func_int32_t_s_s(((g_1540 = (g_2061 = (safe_lshift_func_int8_t_s_u((p_7 ^ ((safe_add_func_int16_t_s_s((safe_add_func_int64_t_s_s((l_1595 |= g_569), ((g_1534 & (safe_sub_func_uint16_t_u_u((safe_div_func_uint32_t_u_u(l_2548, (g_2230 &= l_2541))), (safe_lshift_func_int16_t_s_u(l_2632, (g_120 == (safe_mul_func_int16_t_s_s((g_572 = ((g_20 = (safe_lshift_func_uint16_t_u_u((4L <= g_264), p_6))) & 0x7864L)), l_2632)))))))) , (-9L)))), l_2560)) != 65535UL)), 2)))) ^ 4294967295UL), l_2326)), p_6)) || 0x508D9D24L) , l_2198) ^ g_1081) & g_1913), 0x2FEA000BL)))) || 8L) , l_2438);
                        p_5 = ((safe_div_func_uint64_t_u_u((safe_sub_func_int32_t_s_s((0x84ADL == l_1595), (safe_unary_minus_func_int32_t_s(g_2161)))), (safe_sub_func_int16_t_s_s((g_448 | (p_7 || ((safe_sub_func_uint32_t_u_u(((l_2560 |= p_5) && (-1L)), (safe_div_func_uint16_t_u_u(((safe_sub_func_int8_t_s_s((l_2372 = g_1033), (safe_rshift_func_int16_t_s_s((8UL >= p_5), 14)))) ^ 0x3D0ADB30L), p_5)))) <= g_2161))), p_7)))) && (-1L));
                        l_2655 = (-1L);
                        l_1597 = (g_571 || (l_2560 = ((safe_mod_func_uint16_t_u_u((6L >= (((((l_2559 & ((safe_sub_func_int16_t_s_s(l_2246, (safe_div_func_uint16_t_u_u(l_2662, l_2438)))) < (((l_2663 = g_2230) && p_7) || ((g_655 = (safe_mod_func_int16_t_s_s((safe_mul_func_int16_t_s_s((safe_mul_func_uint16_t_u_u((safe_lshift_func_uint16_t_u_s(((((g_1035 , p_6) <= p_6) == g_448) >= 0x08L), 7)), p_7)), g_1200)), p_5))) | p_6)))) , (-1L)) > 0L) < g_354) == g_787)), l_2367)) || g_227)));
                    }
                    g_2570 |= g_1072;
                }
                else
                {
                    return l_2586;
                }
            }
            g_195 = 0x2.6A1146p-53;
        }
        --g_2679;
        if ((l_1954 || ((safe_div_func_int32_t_s_s(l_2133, (p_6 & (safe_mod_func_int64_t_s_s((18446744073709551615UL && (safe_lshift_func_uint8_t_u_u(0x6FL, (safe_add_func_int16_t_s_s(((g_1540 = (safe_sub_func_int64_t_s_s(((p_5 > ((safe_add_func_int32_t_s_s((safe_mod_func_int8_t_s_s(0x66L, ((safe_div_func_int64_t_s_s(l_2611, (safe_add_func_uint64_t_u_u((safe_mul_func_uint8_t_u_u((((g_448 = (safe_mul_func_uint8_t_u_u((((((((g_1340 , 0xAFL) >= g_1953) || 1UL) || p_5) , g_2305) || 1UL) == 0L), l_2704))) | 0x0193EA588E03B6A8LL) >= l_2372), p_7)), 0x610FD9774D4443C8LL)))) | p_7))), p_6)) > p_6)) || l_1948), 0L))) , l_2105), 0x30D6L))))), 0x69FFFE49629CC27CLL))))) >= 0xD8A9L)))
        {
            float l_2705 = (-0x5.Ap-1);
            return l_2704;
        }
        else
        {
            uint8_t l_2723 = 255UL;
            int32_t l_2724 = 0L;
            l_2724 = ((g_1216 >= (safe_sub_func_float_f_f((g_1913 , (safe_mul_func_float_f_f((+(safe_mul_func_float_f_f(((safe_div_func_float_f_f(l_1954, (safe_add_func_float_f_f((safe_add_func_float_f_f((l_2676 = 0x5.ED4704p-55), (0xF.1F0A67p-60 >= (g_599 , (((safe_div_func_float_f_f(g_2376, 0x1.Bp+1)) <= ((safe_mul_func_float_f_f((l_2723 = 0xC.349992p-48), p_6)) >= 0x1.2p+1)) == (-0x1.3p-1)))))), l_1598)))) != g_2178), 0x1.9DB87Bp-63))), g_2230))), 0x0.4A97DFp-44))) <= 0x8.Ep-1);
            g_354 |= (safe_sub_func_int16_t_s_s(l_2372, p_6));
        }
    }
    l_1948 = (((safe_div_func_float_f_f(((l_1952 = ((safe_div_func_float_f_f(p_7, g_1034)) >= ((g_195 = (safe_mul_func_float_f_f((+0xA.8FFB9Cp-48), (((safe_mul_func_float_f_f((((((safe_mul_func_uint8_t_u_u(((++l_2738) ^ (g_448 |= (safe_lshift_func_uint16_t_u_u((l_1955 &= (g_153 &= p_7)), 9)))), (safe_rshift_func_uint8_t_u_u((g_1953 = (safe_lshift_func_uint8_t_u_s(g_1487, (safe_mul_func_int16_t_s_s((safe_div_func_int64_t_s_s(0x5E3D1C0C530E0E94LL, (l_2368 &= (g_568 == ((safe_add_func_int32_t_s_s((safe_mul_func_uint16_t_u_u(0x40DDL, (l_1950 , p_5))), 0xD08F7386L)) , p_6))))), 0L))))), p_7)))) > 3UL) != l_2663) , l_1956) >= l_2755), g_2230)) >= p_6) == p_6)))) != g_152))) == l_2437), g_1853)) , g_120) == g_1254);
    return g_2178;
}
uint16_t func_11(const uint32_t p_12, float p_13, uint16_t p_14)
{
    uint64_t l_1549 = 1UL;
    float l_1560 = 0x0.5p+1;
    int32_t l_1561 = 0x80FA5526L;
    l_1561 = (p_12 || (((safe_mod_func_int32_t_s_s((safe_lshift_func_int16_t_s_u((g_264 = 0xA170L), (l_1549 == (((safe_add_func_uint8_t_u_u((safe_lshift_func_int16_t_s_s(((((((0xD03B55CEL && 4294967295UL) & ((safe_sub_func_int16_t_s_s((safe_sub_func_uint32_t_u_u(g_787, g_1486)), (safe_rshift_func_uint8_t_u_s(p_14, ((l_1549 | p_12) & p_12))))) , g_360)) , 3UL) <= g_1494) && l_1549) && l_1549), 10)), p_14)) && 0x1AFA6055L) && g_655)))), 0xC52F9CC4L)) == l_1549) & l_1549));
    for (g_234 = 0; (g_234 >= 35); g_234 = safe_add_func_int32_t_s_s(g_234, 4))
    {
        if (p_12)
            break;
    }
    return l_1549;
}
float func_29(uint32_t p_30)
{
    uint16_t l_39 = 0x1A8FL;
    int32_t l_40 = 0x47825498L;
    uint16_t l_66 = 5UL;
    g_1540 = (((safe_div_func_float_f_f((func_34((l_39 &= g_8), p_30, (l_40 && ((g_41 = p_30) , (safe_lshift_func_int8_t_s_s(func_44(g_41, g_8, p_30, (((safe_rshift_func_int16_t_s_u(((((l_40 = (safe_mul_func_uint8_t_u_u((safe_sub_func_uint16_t_u_u((((safe_sub_func_int16_t_s_s(0xC73BL, ((safe_sub_func_uint16_t_u_u((((func_60(((safe_add_func_int8_t_s_s((0xF5L >= l_40), g_8)) , l_40), p_30, l_66) & p_30) < p_30) ^ l_66), 0L)) , p_30))) , g_1254) != 0x02L), p_30)), 0x8BL))) , g_1072) & l_66) , p_30), 6)) , g_129) || 0x1228348AL), p_30), 5)))), g_586) <= 0x3.B840B3p+6), 0x1.7p+1)) , l_39) | p_30);
    return p_30;
}
float func_34(uint8_t p_35, uint64_t p_36, int64_t p_37, uint32_t p_38)
{
    return p_36;
}
int8_t func_44(uint8_t p_45, int8_t p_46, uint32_t p_47, uint16_t p_48, uint16_t p_49)
{
    uint64_t l_1416 = 0x66D54D8773276BD0LL;
    int32_t l_1417 = 0x3691C6DEL;
    int32_t l_1418 = 0x0FB35D4AL;
    int16_t l_1423 = 0L;
    int32_t l_1427 = 0xFCBCCD5FL;
    uint8_t l_1428 = 0xC4L;
    uint32_t l_1448 = 18446744073709551611UL;
    uint32_t l_1453 = 0x91977CE0L;
    int32_t l_1525 = 3L;
    int32_t l_1526 = 6L;
    int32_t l_1527 = 0xAC7B1A05L;
    int32_t l_1528 = 6L;
    int32_t l_1529 = (-5L);
    int16_t l_1530 = 0x4309L;
    int32_t l_1531 = 0x8C14BBC1L;
    int32_t l_1532 = 0x15C5332AL;
    int32_t l_1533 = 2L;
    l_1417 = l_1416;
    if (((p_46 != (g_519 || (p_47 || ((((l_1417 = (((l_1417 & (l_1418 = g_599)) || (((((safe_div_func_uint16_t_u_u(((g_519 & (safe_sub_func_int32_t_s_s(((g_227 ^= g_787) & (l_1417 >= (0xFEL <= 0x87L))), l_1423))) <= 2UL), g_567)) | g_935) , 0x1353BB39CF85F482LL) > (-1L)) , 0x9969556FL)) >= 0x77B18F23064AEE2FLL)) , g_655) > l_1416) == l_1423)))) , 0x7BBAB7D7L))
    {
        int16_t l_1426 = 0xE792L;
        for (p_45 = 0; (p_45 != 37); ++p_45)
        {
            ++l_1428;
        }
        p_45 = p_45;
    }
    else
    {
        int32_t l_1431 = 1L;
        int8_t l_1442 = 0x4AL;
        int32_t l_1443 = 0L;
        int32_t l_1493 = 0xE566ED64L;
        g_1135 = (p_45 = ((((l_1427 = g_787) , (l_1431 &= (-9L))) , 0xFF3AFF8EL) , p_45));
        g_454 = (safe_add_func_float_f_f((safe_sub_func_float_f_f((l_1431 != (((l_1427 = p_46) , ((+(((g_389 = (0xDF07B2263F5F61FFLL != (p_45 && 0x9161CD77260B7E06LL))) > g_1071) , (l_1417 = (l_1443 = ((+((((safe_div_func_float_f_f(((((safe_mul_func_float_f_f((p_48 > ((g_234 <= p_46) > l_1418)), l_1442)) <= p_48) >= l_1442) < 0x0.6p-1), (-0x1.8p+1))) != l_1442) >= 0x1.3p-1) >= g_80)) != p_49))))) == (-0x1.Dp+1))) >= g_348)), p_49)), 0xE.E60056p+19));
        l_1431 = (safe_div_func_float_f_f(p_47, ((safe_div_func_float_f_f((g_454 = ((((0x4.68717Cp-47 <= (-0x8.Ap+1)) == ((0x0.C0DDA4p-46 <= (0x9.9p-1 == p_47)) != 0xA.DB54B5p+98)) > (l_1448 == (safe_sub_func_float_f_f((safe_add_func_float_f_f(g_72, l_1453)), p_48)))) <= g_1254)), (-0x1.0p+1))) >= (-0x10.7p-1))));
        for (g_650 = 27; (g_650 <= 28); g_650++)
        {
            uint32_t l_1476 = 4294967295UL;
            int32_t l_1483 = 0x5C16F7EAL;
            int32_t l_1484 = 4L;
            int32_t l_1489 = (-1L);
            int32_t l_1491 = 0x2B5F62F0L;
            if (((l_1431 &= (safe_add_func_int32_t_s_s(((((0xC.E52B8Fp-93 >= (safe_sub_func_float_f_f(0x9.6FEDC4p+25, (safe_add_func_float_f_f(((((safe_div_func_float_f_f((((((safe_rshift_func_int8_t_s_s((((p_49 == (l_1418 && (((p_47 = (l_1483 = (safe_div_func_int32_t_s_s((safe_mod_func_int8_t_s_s((((safe_div_func_uint16_t_u_u(g_153, (p_48 = 1UL))) < p_47) > ((((p_45 , (safe_sub_func_int16_t_s_s(((safe_mod_func_uint16_t_u_u((--l_1476), (safe_lshift_func_int16_t_s_u(((safe_lshift_func_uint8_t_u_s((1L ^ p_49), p_49)) == p_47), g_239)))) > g_485), p_49))) , 0xB.1A65ACp-40) < (-0x1.8p+1)) , 0x99L)), g_1254)), g_485)))) > g_449) == l_1443))) , 0UL) != 0x88L), 3)) , (-0x9.Bp+1)) , 0L) , p_49) > 0x0.0p+1), p_46)) > g_599) > p_46) > l_1484), p_49))))) , g_485) | p_49) != 1UL), g_153))) || g_330))
            {
                int8_t l_1485 = 0x7FL;
                int32_t l_1490 = (-3L);
                if (p_48)
                    break;
                g_1494++;
                for (l_1442 = 0; (l_1442 > 10); l_1442 = safe_add_func_int8_t_s_s(l_1442, 1))
                {
                    g_448 &= 0L;
                    l_1418 = p_48;
                }
            }
            else
            {
                uint32_t l_1514 = 0x058A4335L;
                int32_t l_1522 = (-1L);
                g_152 = (((g_1492 = (safe_div_func_float_f_f((g_239 <= (!g_997)), ((((l_1522 = (safe_mul_func_float_f_f((safe_mul_func_float_f_f(((g_1081 , (safe_mul_func_float_f_f(g_80, (safe_div_func_float_f_f((((safe_sub_func_float_f_f(((((safe_add_func_float_f_f(l_1514, (safe_div_func_float_f_f((safe_div_func_float_f_f((-(g_454 = (l_1514 == g_152))), (g_348 == ((safe_div_func_float_f_f(0x2.711D50p-37, (-0x1.8p+1))) == g_1082)))), 0xC.50FAB5p-48)))) >= p_48) >= (-0x5.1p-1)) <= p_46), g_1216)) != g_148) != 0xB.C4031Fp+34), g_260))))) <= l_1514), 0x2.Dp-1)), 0xC.7F8096p-99))) <= g_650) == 0x6.BF0C1Dp-7) != 0xD.E127F1p+53)))) == l_1514) == (-0x2.5p-1));
            }
        }
    }
    g_1534++;
    g_1537--;
    return p_45;
}
int16_t func_60(float p_61, uint32_t p_62, uint32_t p_63)
{
    int64_t l_73 = 0x2069719EFCC72FDDLL;
    int32_t l_482 = (-1L);
    uint8_t l_513 = 252UL;
    int32_t l_592 = 1L;
    int32_t l_594 = 1L;
    int32_t l_595 = 3L;
    uint32_t l_734 = 0xC39AE923L;
    int8_t l_769 = 0x7DL;
    uint16_t l_898 = 3UL;
    uint32_t l_1021 = 8UL;
    int64_t l_1125 = 0xE08EE8A5E798682BLL;
    int32_t l_1134 = 0x36DCE20CL;
    uint16_t l_1179 = 7UL;
    uint32_t l_1213 = 18446744073709551614UL;
    int32_t l_1228 = 0x1DFCFB40L;
    int32_t l_1229 = (-1L);
    uint32_t l_1234 = 0x14533909L;
    int32_t l_1381 = 0L;
    uint16_t l_1407 = 1UL;
    if (func_67(g_41, g_41, (l_73 = 0xD6B1F848L), (safe_mul_func_int16_t_s_s(((g_8 ^ func_76(g_41)) < (!(g_485 &= (safe_div_func_int16_t_s_s((g_319 > l_482), (safe_div_func_uint16_t_u_u((0xC50AL >= 0xD4EDL), l_482))))))), g_319))))
    {
        uint32_t l_490 = 4294967287UL;
        int64_t l_495 = 0L;
        int32_t l_559 = (-10L);
        int32_t l_560 = 0L;
        int32_t l_563 = (-1L);
        int32_t l_651 = 0xC910B192L;
        int32_t l_653 = (-6L);
        int32_t l_654 = 4L;
        int16_t l_783 = 0x104DL;
        int32_t l_784 = 0x1585EEB9L;
        uint8_t l_882 = 0x51L;
        int64_t l_1032 = (-5L);
        int8_t l_1042 = 0x03L;
        int8_t l_1045 = 0x5DL;
        uint64_t l_1058 = 18446744073709551610UL;
        uint32_t l_1099 = 1UL;
        int32_t l_1323 = (-7L);
        g_354 = (safe_rshift_func_uint16_t_u_u(((l_490--) >= p_62), (safe_sub_func_uint16_t_u_u(((g_449 | l_495) || p_63), ((safe_lshift_func_int16_t_s_s((safe_mod_func_int32_t_s_s(l_495, g_389)), 8)) >= 0xFF05L)))));
        if ((3UL > p_62))
        {
            uint64_t l_520 = 0x014EBBF1EA397028LL;
            int32_t l_562 = 0L;
            int32_t l_570 = 1L;
            int32_t l_596 = 0x491DC323L;
            int32_t l_598 = 0x28FC56EBL;
            int32_t l_647 = 0x4AF0CEFFL;
            int32_t l_648 = 2L;
            int32_t l_649 = 2L;
            int32_t l_652 = 0L;
            int32_t l_687 = 0xF897C825L;
            int32_t l_785 = 0xC3C60510L;
            uint16_t l_831 = 0UL;
            float l_850 = 0x9.9p+1;
            int64_t l_867 = 1L;
            if ((~(safe_rshift_func_int8_t_s_u(((safe_div_func_uint16_t_u_u(((((safe_rshift_func_uint16_t_u_s((safe_mod_func_int64_t_s_s((((safe_mul_func_int16_t_s_s(((-4L) | 1L), g_148)) || (safe_mod_func_int8_t_s_s(l_513, (0UL || (p_63 || (safe_mod_func_uint64_t_u_u((((+(g_519 = ((safe_add_func_uint16_t_u_u((p_62 = ((p_62 & g_8) & 0x4126L)), p_63)) , 3UL))) >= 0x2DD5L) , l_513), p_63))))))) , 0xC927A8550386D169LL), l_520)), 11)) , p_62) , (-1L)) ^ p_63), l_513)) , 6L), 2))))
            {
                int8_t l_542 = 8L;
                int32_t l_561 = 3L;
                int32_t l_564 = (-4L);
                int32_t l_565 = 0L;
                int32_t l_658 = 0xFEF0D657L;
                for (g_261 = 0; (g_261 >= (-13)); --g_261)
                {
                    int32_t l_545 = 0xCD06F123L;
                    int32_t l_587 = 0L;
                    int32_t l_591 = (-8L);
                    int32_t l_593 = 0xEB59930AL;
                    int32_t l_597 = 0x99373E16L;
                    if ((0x427A1260L == (((g_153 >= ((((safe_rshift_func_int8_t_s_u((g_8 <= ((safe_add_func_float_f_f(((((((+((safe_mul_func_float_f_f((safe_div_func_float_f_f((safe_sub_func_float_f_f((0x0.A53A96p+95 >= (g_195 = ((l_545 = (1UL != (safe_rshift_func_uint16_t_u_u(65535UL, ((safe_mul_func_int16_t_s_s((safe_sub_func_int32_t_s_s((safe_sub_func_uint8_t_u_u(l_542, ((((p_62 == (0xB4A1280FL < g_261)) , (-1L)) || p_63) <= p_63))), 4294967295UL)), 0x15F2L)) >= g_148))))) , 0x0.6p+1))), p_61)), g_118)), g_355)) <= l_73)) > p_61) >= 0x9.6272C8p-18) != 0x7.Ep-1) > l_513) != (-0x6.2p+1)), g_261)) , 4294967288UL)), g_264)) > l_495) && 255UL) <= g_41)) && g_8) > 0x3DEE22F16A017BABLL)))
                    {
                        uint16_t l_546 = 65535UL;
                        int32_t l_547 = 1L;
                        int32_t l_566 = 0xECB3F41BL;
                        l_547 = l_546;
                        l_545 = (((g_260 = ((p_61 = (0xF.74AC04p-19 >= ((safe_mul_func_uint8_t_u_u((safe_add_func_uint16_t_u_u((((l_547 = ((((safe_lshift_func_int16_t_s_u((+0x70196E37L), 13)) <= (247UL >= (safe_add_func_int32_t_s_s(p_62, (safe_add_func_uint32_t_u_u((++g_572), g_148)))))) == (safe_mod_func_uint64_t_u_u((!((~(-1L)) , (g_485 = ((safe_add_func_uint16_t_u_u((safe_lshift_func_int16_t_s_s((g_319 | ((65534UL == l_561) & g_129)), p_62)), 0xD61BL)) | 0x10539188F1ED797ALL)))), l_545))) & 0xE7AAC79CL)) & p_62) || 1UL), p_63)), p_63)) , p_61))) != p_63)) > p_63) < (-0x1.0p-1));
                    }
                    else
                    {
                        int64_t l_583 = (-1L);
                        int32_t l_584 = (-3L);
                        int32_t l_585 = (-2L);
                        if (g_569)
                            break;
                        ++g_588;
                        if (p_62)
                            continue;
                    }
                    --g_599;
                    for (g_588 = 0; (g_588 > 51); ++g_588)
                    {
                        return l_587;
                    }
                    l_561 = (((safe_mul_func_int8_t_s_s(((g_234 || (safe_div_func_uint32_t_u_u((safe_mul_func_int16_t_s_s(0xD473L, p_62)), (safe_rshift_func_int8_t_s_s((((safe_rshift_func_int16_t_s_u((!((safe_mul_func_uint8_t_u_u((safe_rshift_func_uint16_t_u_s((((safe_unary_minus_func_int16_t_s((g_569 = 0L))) && (((l_596 = 0x706CL) && (!((g_568 || (!(g_80 == ((safe_add_func_float_f_f((safe_add_func_float_f_f((safe_mul_func_float_f_f((((((((p_63 > ((0x5.969EDBp+74 != g_599) >= 0x4.9p+1)) >= g_8) <= l_565) > g_261) < l_563) <= g_569) != p_62), 0x7.Ap+1)), p_63)), g_234)) , g_568)))) ^ l_565))) > p_63)) , l_587), 0)), p_62)) & l_513)), p_62)) < p_62) >= g_354), 0))))) ^ l_570), l_562)) > g_80) , l_490);
                }
                l_565 &= (safe_rshift_func_uint8_t_u_u((g_234 = 255UL), (((g_572 = (~(((safe_unary_minus_func_uint8_t_u((safe_add_func_int64_t_s_s((safe_rshift_func_int16_t_s_s(((((safe_rshift_func_int16_t_s_u(p_62, 2)) || (((safe_rshift_func_int8_t_s_s((p_62 = p_62), (safe_sub_func_uint32_t_u_u((9L < g_485), (l_561 = (((((+(((((l_561 != 0xAC7BL) >= ((-10L) | (safe_sub_func_int16_t_s_s(((safe_add_func_uint64_t_u_u(g_449, l_73)) != g_227), p_63)))) , p_63) < 9UL) > p_63)) && g_567) == g_319) & 0L) , 0x01B06048L)))))) ^ 0x360C207DL) , (-10L))) == g_227) | g_588), 3)), g_360)))) == l_563) & p_63))) , 1UL) , 0xA3L)));
                g_655--;
                g_659++;
            }
            else
            {
                uint16_t l_662 = 0x6F76L;
                l_651 = p_63;
                --l_662;
            }
            l_594 &= (safe_sub_func_uint8_t_u_u((p_62 > (g_355 ^ ((((+((g_264 , (7L && ((((l_563 = (-1L)) >= p_62) || l_482) | ((((safe_mul_func_int8_t_s_s((g_571 < ((safe_mod_func_int32_t_s_s((1UL == g_571), l_559)) <= l_559)), l_482)) , l_490) > l_562) <= p_63)))) , l_595)) , g_354) < l_559) , 1L))), p_62));
            for (l_563 = (-18); (l_563 >= 25); l_563++)
            {
                int32_t l_727 = 0xD643D6F1L;
                int32_t l_733 = 0xBCD9AEAAL;
                int64_t l_782 = 0x337D8999A8BA244CLL;
                int32_t l_786 = 0x6715F2F0L;
                if ((safe_div_func_int64_t_s_s(((p_63 , ((p_62 || (l_570 & g_319)) == (((l_482 = ((+(safe_mod_func_uint32_t_u_u(g_655, (safe_add_func_uint16_t_u_u(2UL, ((1UL >= 0x5EFAAA2DL) , (safe_mod_func_int8_t_s_s((((safe_div_func_uint32_t_u_u(p_63, g_655)) && l_687) >= l_652), l_594)))))))) > g_571)) , g_448) || l_595))) , g_571), l_654)))
                {
                    uint32_t l_688 = 0x0310098DL;
                    int32_t l_735 = (-6L);
                    ++l_688;
                    for (l_688 = 0; (l_688 == 19); ++l_688)
                    {
                        int16_t l_709 = 0x0A0EL;
                        g_485 ^= (safe_sub_func_int32_t_s_s((safe_mod_func_uint64_t_u_u((safe_div_func_uint64_t_u_u(0xA5DED12DA6B6E503LL, g_586)), ((safe_rshift_func_uint16_t_u_u((((safe_rshift_func_int8_t_s_u((g_519 , ((((g_448 = (((safe_mul_func_int8_t_s_s(((safe_mod_func_uint64_t_u_u(p_62, g_567)) && 1L), (((g_572 , (((safe_mod_func_int32_t_s_s(l_709, (l_651 |= (0x6DA3L & 1UL)))) != p_62) <= p_63)) & g_599) , 1UL))) <= g_80) >= 0x774462E8L)) == 0x8703EAB7F9D863FBLL) & g_710) , 6L)), l_563)) == g_354) || p_63), 13)) & l_598))), 0xCEC0E2BEL));
                        l_733 = ((p_62 ^ g_485) || ((l_735 = (safe_lshift_func_int8_t_s_u(((safe_add_func_int8_t_s_s(0x79L, ((0x08L && (safe_div_func_int16_t_s_s((safe_mod_func_int64_t_s_s(l_688, (safe_rshift_func_int16_t_s_u((safe_rshift_func_int16_t_s_u((p_62 = g_655), ((safe_sub_func_uint8_t_u_u(((safe_add_func_int32_t_s_s(((l_727 = l_709) != ((safe_unary_minus_func_int16_t_s(1L)) < (safe_mul_func_int8_t_s_s((safe_rshift_func_uint8_t_u_u(l_733, l_652)), 4UL)))), l_733)) >= 0xBB9C00E7L), p_63)) == 0xB51CE803C458C4F0LL))), g_599)))), l_734))) >= p_63))) | g_148), p_63))) && l_649));
                        return p_62;
                    }
                    l_649 = (safe_mul_func_int16_t_s_s(8L, (l_560 = g_710)));
                }
                else
                {
                    const int8_t l_742 = (-1L);
                    l_592 = l_595;
                    l_652 = (l_559 , (safe_add_func_float_f_f((p_61 = (safe_sub_func_float_f_f(((((g_389 = (((l_742 >= (((g_80 > ((safe_add_func_int16_t_s_s((g_568 = 1L), p_63)) <= (safe_rshift_func_int8_t_s_u(((p_62 = (((~(safe_mul_func_int16_t_s_s((l_594 = (((safe_add_func_uint16_t_u_u((safe_add_func_int64_t_s_s((((safe_mod_func_uint16_t_u_u(((g_354 ^= (l_570 = ((((((safe_sub_func_uint32_t_u_u(((((safe_lshift_func_int16_t_s_s((g_760 >= (((safe_div_func_int64_t_s_s(((-1L) <= ((((safe_rshift_func_uint8_t_u_u(((safe_div_func_uint64_t_u_u((((l_559 = ((safe_mul_func_int16_t_s_s(((((l_769 <= ((safe_add_func_float_f_f(l_733, 0x3.51CE9Ep+70)) <= p_63)) , l_598) != g_360) && 255UL), 0x3739L)) & p_63)) ^ g_234) == p_63), l_742)) && 0xA9536EFDA3FE59EDLL), 0)) == 0x3D80L) < p_62) > l_742)), p_63)) > g_227) , p_62)), p_63)) | 0x268ED9DB83B3F291LL) & 0xF651L) | g_586), l_733)) ^ p_63) != p_63) != 0xB86D6406L) | 0L) == p_62))) | l_592), p_62)) , g_355) < l_727), p_63)), g_8)) == l_73) , l_733)), l_742))) && 0L) | 0x4AC1DDE57011C116LL)) < p_63), l_592)))) | 0x77C1CED1L) > 9L)) < g_389) && p_63)) != 0x55DB0BA435A037DALL) , l_495) == l_727), 0x1.825AB7p+19))), p_63)));
                    l_654 = (0x83L == (p_63 , (((safe_div_func_int64_t_s_s(g_568, (65535UL | (safe_add_func_uint8_t_u_u(l_563, (safe_div_func_int16_t_s_s((((safe_sub_func_int16_t_s_s(((p_63 , (safe_sub_func_int64_t_s_s(((-2L) != g_567), p_63))) <= l_482), l_734)) , l_495) , g_239), 0x5146L))))))) , p_62) || l_513)));
                }
                ++g_787;
                if ((safe_lshift_func_uint8_t_u_u((safe_mul_func_int8_t_s_s(g_485, (safe_add_func_uint8_t_u_u((safe_mod_func_int8_t_s_s(((((((!g_448) && (safe_sub_func_int32_t_s_s(((l_652 &= (safe_lshift_func_int8_t_s_u(((safe_mod_func_int32_t_s_s(1L, (safe_rshift_func_int8_t_s_s((safe_mod_func_int8_t_s_s(p_63, l_786)), 5)))) >= (safe_div_func_int32_t_s_s((p_63 > l_520), ((++g_811) , (safe_add_func_int16_t_s_s((!(+((g_129 ^ (safe_sub_func_int32_t_s_s((g_659 , p_63), 0L))) ^ g_599))), p_63)))))), 1))) >= 65527UL), 0x8D94FDDDL))) != g_485) , p_62) <= 0x3446L) || l_559), l_734)), g_519)))), g_148)))
                {
                    float l_828 = 0x0.923392p+2;
                    int32_t l_846 = 5L;
                    g_239 = p_63;
                    g_348 = ((((((safe_add_func_uint32_t_u_u((safe_lshift_func_uint16_t_u_u((((g_153 != ((((safe_sub_func_uint32_t_u_u((safe_div_func_uint64_t_u_u(g_650, ((safe_add_func_uint16_t_u_u((l_831 <= (((safe_lshift_func_uint8_t_u_u(p_62, ((((safe_sub_func_int64_t_s_s(0x139A13855A41B0CALL, (safe_sub_func_uint8_t_u_u(g_571, (safe_lshift_func_uint16_t_u_u(0xB8FEL, 4)))))) , ((safe_add_func_uint16_t_u_u(((safe_mod_func_uint8_t_u_u((safe_add_func_uint16_t_u_u(g_129, g_710)), p_63)) ^ 1UL), (-10L))) == l_687)) , l_594) > p_63))) & l_846) <= p_62)), 0x11C1L)) , p_62))), g_80)) , 4294967286UL) != l_784) ^ l_846)) ^ (-7L)) & l_846), g_330)), l_594)) , p_62) == l_782) | g_655) , l_846) >= p_62);
                    l_850 = ((safe_div_func_float_f_f(l_846, ((((p_63 == p_62) < (((+g_239) , l_846) >= ((p_61 > (l_520 < 0xA.A842E9p-32)) == g_148))) == p_61) >= 0x1.8p+1))) == l_687);
                }
                else
                {
                    g_354 = (l_733 != (safe_rshift_func_uint8_t_u_u((((safe_mod_func_uint64_t_u_u((((safe_mul_func_int8_t_s_s((p_62 | p_62), ((safe_add_func_int32_t_s_s(((l_490 && p_62) | ((safe_mod_func_uint8_t_u_u((((l_769 , (safe_rshift_func_int8_t_s_s((safe_add_func_uint16_t_u_u((l_769 | (g_655 = (p_63 ^ (safe_rshift_func_int8_t_s_u(l_520, 1))))), 0L)), g_354))) == p_62) <= 0xC23E226CL), (-7L))) < l_867)), p_62)) == 1L))) | l_490) & 0x3C19L), g_41)) >= l_595) != 0x398CL), 7)));
                }
            }
        }
        else
        {
            uint8_t l_897 = 253UL;
            int32_t l_901 = 0xD63683DFL;
            uint8_t l_902 = 248UL;
            int8_t l_966 = 0x44L;
            int8_t l_996 = 0x7DL;
            uint8_t l_1016 = 0x7DL;
            for (g_129 = (-19); (g_129 < 26); g_129++)
            {
                int32_t l_874 = 0x15FF63ABL;
                int32_t l_883 = 0x89C69E5CL;
                int32_t l_886 = 0xBEC950A6L;
                p_62 = (safe_div_func_uint16_t_u_u(g_319, ((((safe_add_func_int8_t_s_s(l_874, (g_389 , ((((+((safe_sub_func_int64_t_s_s((safe_rshift_func_uint8_t_u_s((safe_lshift_func_uint8_t_u_u((l_883 = l_882), ((((safe_rshift_func_uint8_t_u_u(((((p_63 | (l_595 = ((l_886 = 0x5A73BA51L) & ((safe_sub_func_uint16_t_u_u((((((safe_mul_func_int8_t_s_s(((safe_mod_func_int64_t_s_s(((((g_129 , (safe_add_func_uint8_t_u_u((((safe_lshift_func_int8_t_s_u(((0x2241L != 0UL) ^ p_62), 0)) < l_482) , 253UL), l_559))) >= 0x6C03L) == g_449) || l_897), l_898)) < (-5L)), g_655)) || g_588) < p_62) > l_874) , p_62), l_897)) == l_734)))) != p_63) != p_62) >= g_80), p_62)) < l_653) & g_120) ^ p_63))), g_568)), g_120)) , l_897)) == p_62) >= g_485) > 0x17D29C467B098357LL)))) && l_897) , p_61) , g_485)));
                l_901 = (g_118 = (safe_mul_func_float_f_f(0x0.Dp+1, (l_874 = l_897))));
                g_448 &= 1L;
            }
            if (g_129)
            {
                g_787 = l_902;
            }
            else
            {
                int32_t l_932 = 7L;
                uint32_t l_936 = 0x282ADF5CL;
                int32_t l_937 = (-1L);
                uint16_t l_944 = 1UL;
                for (g_811 = 0; (g_811 != 42); g_811 = safe_add_func_int64_t_s_s(g_811, 7))
                {
                    const float l_909 = 0x6.DF625Cp+18;
                    int8_t l_915 = 0xA0L;
                    g_260 = ((safe_sub_func_float_f_f(((safe_lshift_func_int8_t_s_u((((p_63 < 1UL) | (safe_mod_func_int8_t_s_s((g_448 = ((((safe_mod_func_int64_t_s_s((g_389 ^ (l_594 ^ ((l_901 = (g_80 = (p_63 & g_389))) | ((~l_915) < (((safe_sub_func_float_f_f((safe_div_func_float_f_f(g_485, (safe_mul_func_float_f_f((g_148 >= l_592), l_734)))), g_227)) , 1L) & 1UL))))), g_449)) <= p_63) , 0x3E0784B6L) >= p_62)), g_319))) || 0x98993C5AL), 2)) , 0x0.0p+1), l_897)) == g_227);
                    if ((p_62 || (safe_add_func_uint16_t_u_u((safe_div_func_int16_t_s_s(1L, (l_937 &= ((6UL ^ (l_653 = (g_935 = (l_651 = (((safe_div_func_int8_t_s_s(6L, ((((safe_sub_func_int8_t_s_s(((((safe_add_func_int32_t_s_s((l_882 != g_120), (l_932 >= g_389))) && (safe_rshift_func_uint16_t_u_s((((((g_599 || 0x83E85982D05961A0LL) ^ 0xECL) && p_63) == 0xEAL) <= 0x05L), 7))) ^ 0x75F9L) > g_655), p_63)) | g_355) & l_902) , 250UL))) <= 0x38L) , 0xFFC4ECF6A4A49F93LL))))) >= l_936)))), g_129))))
                    {
                        uint32_t l_955 = 0UL;
                        g_330 = (l_955 = (safe_rshift_func_int8_t_s_s(p_62, ((g_234 = 0UL) || ((0x0A745220L || (safe_lshift_func_uint16_t_u_u(((safe_lshift_func_int8_t_s_u((((l_882 && ((((4294967295UL > (g_448 &= (((l_937 | (g_389 = (++l_944))) >= (safe_div_func_int16_t_s_s(1L, (safe_lshift_func_int8_t_s_s((g_572 = (safe_add_func_int64_t_s_s((safe_sub_func_uint64_t_u_u(0xA6502F10B91E8C5CLL, (((0x0.7p+1 <= 0x0.Ap-1) , p_63) < l_932))), l_936))), g_227))))) | g_586))) <= 0x06B58104L) && 0x4CD54D56L) || l_897)) , g_485) || p_63), p_63)) != p_62), l_651))) , p_62)))));
                        return l_769;
                    }
                    else
                    {
                        uint16_t l_960 = 0x8599L;
                        l_960 = (1L >= ((safe_add_func_uint16_t_u_u(g_227, g_227)) > 7UL));
                        g_330 = p_62;
                        if (l_651)
                            continue;
                    }
                }
                if ((((l_559 = (!((l_937 = g_227) , l_651))) || p_63) == ((l_932 , (((safe_div_func_float_f_f(0x9.8DB4CEp-90, ((((safe_div_func_float_f_f((l_966 = p_63), (safe_sub_func_float_f_f(l_936, (g_72 = 0x1.Cp+1))))) > (safe_sub_func_float_f_f(((safe_sub_func_float_f_f(((((safe_rshift_func_uint16_t_u_s((((safe_mod_func_int32_t_s_s(p_62, l_784)) == 0x33L) < p_62), g_153)) ^ 6L) != 255UL) , g_655), l_490)) < 0xD.235F69p-12), p_62))) <= g_195) >= 0x7.219DCAp+39))) , 18446744073709551611UL) | p_62)) >= p_63)))
                {
                    return p_62;
                }
                else
                {
                    float l_981 = 0xF.80ED83p-86;
                    int32_t l_982 = 0L;
                    int32_t l_983 = 5L;
                    for (g_519 = 0; (g_519 <= 7); g_519++)
                    {
                        uint64_t l_984 = 18446744073709551615UL;
                        int32_t l_995 = 1L;
                        l_983 &= (0x12DADA99L && (safe_add_func_int64_t_s_s((p_62 != ((((((((((((l_984++) <= ((l_995 = (safe_mul_func_float_f_f((g_319 , (safe_mul_func_float_f_f(((l_901 = g_572) , (p_61 = ((-0x1.4p-1) < ((0x5.6p+1 > (safe_sub_func_float_f_f(((safe_sub_func_float_f_f(0x8.4p-1, (p_61 > l_936))) >= g_568), 0xB.E2722Ep+42))) >= l_982)))), g_152))), 0x0.Fp-1))) , l_995)) , g_655) >= g_485) <= p_63) <= l_996) , 0x5E30173DL) || 0x68DE5F50L) == 0UL) != g_811) || 0L) && 0x54L)), p_62)));
                    }
                    l_983 = g_997;
                    return p_63;
                }
            }
            g_454 = (safe_mul_func_float_f_f(((g_195 = ((p_62 = g_80) , (safe_add_func_float_f_f(((!(((((((p_62 , ((+(safe_mod_func_int16_t_s_s((safe_unary_minus_func_int16_t_s((((safe_mod_func_uint64_t_u_u((((safe_lshift_func_int8_t_s_u((safe_sub_func_int8_t_s_s((g_935 , ((safe_rshift_func_int8_t_s_s(((((safe_unary_minus_func_uint32_t_u((l_1016 > (safe_sub_func_int8_t_s_s(g_448, 0x62L))))) && (4UL != ((safe_div_func_uint32_t_u_u((1L <= l_73), g_448)) & p_63))) , l_996) , 0xA3L), 0)) == p_63)), g_586)), g_650)) >= 1UL) , l_495), l_902)) & p_62) == p_63))), g_80))) ^ 0xB9L)) | p_62) == 255UL) , l_594) > p_62) < p_62) > 0x1.Cp+1)) == p_61), l_902)))) >= 0x3.CD3CABp+77), p_63));
        }
        if ((((p_63 &= l_1021) & ((safe_rshift_func_uint8_t_u_s((safe_add_func_int8_t_s_s(g_449, (safe_sub_func_int64_t_s_s((((safe_sub_func_int32_t_s_s(p_62, g_655)) == (p_62 == (safe_lshift_func_uint8_t_u_s((g_1035--), (((safe_div_func_int32_t_s_s(((safe_mul_func_float_f_f((((l_1042 | g_227) != (((-8L) & (((safe_lshift_func_int8_t_s_u((((l_560 = (g_572 = (((65528UL & p_62) & g_355) | 0UL))) && l_784) || p_62), 6)) & p_62) >= (-2L))) || l_513)) , g_485), p_61)) , 8L), l_1045)) && 0x4F55L) < g_811))))) & g_569), p_62)))), g_1034)) < g_264)) ^ 5UL))
        {
            const float l_1054 = 0x0.3p-1;
            uint8_t l_1057 = 1UL;
            l_654 &= (((l_560 &= 4294967295UL) ^ (safe_lshift_func_int8_t_s_u((((safe_mod_func_uint32_t_u_u(l_653, p_62)) != (safe_lshift_func_uint16_t_u_u(g_354, ((safe_mul_func_uint8_t_u_u(g_571, g_234)) || 0x6A22L)))) | (safe_rshift_func_int16_t_s_u(l_1057, (g_448 = (l_1058 < l_595))))), 5))) != 1L);
        }
        else
        {
            int64_t l_1079 = 3L;
            int32_t l_1080 = 7L;
            float l_1126 = 0xD.38DFD3p+86;
            int32_t l_1127 = 0xA8AC195DL;
            if ((safe_sub_func_int8_t_s_s(((safe_rshift_func_uint16_t_u_u(0x2378L, 6)) <= ((g_997 = (safe_mul_func_int16_t_s_s((safe_add_func_int64_t_s_s((((p_61 , g_485) , (!(safe_rshift_func_int16_t_s_u((((++g_1072) == (((((g_148 = p_63) < (g_485 |= (safe_mul_func_int16_t_s_s(((safe_sub_func_uint16_t_u_u((++g_1082), (safe_mod_func_uint64_t_u_u(l_594, (p_62 = ((p_63 < ((g_260 , (p_62 >= (l_654 |= 0x28E3L))) >= 0x28L)) | p_63)))))) , p_62), (-10L))))) && 0xF5L) <= l_1045) > l_1080)) > p_63), 2)))) > g_1070), p_63)), g_659))) >= p_63)), l_490)))
            {
                const int8_t l_1112 = 0x04L;
                int32_t l_1116 = 2L;
                int32_t l_1166 = 0x6156718FL;
                int32_t l_1227 = (-5L);
                int32_t l_1232 = (-1L);
                for (g_227 = 0; (g_227 <= 54); g_227 = safe_add_func_uint16_t_u_u(g_227, 7))
                {
                    float l_1097 = 0xE.61F4B2p-32;
                    int32_t l_1098 = 0x0A964D76L;
                    int32_t l_1115 = (-2L);
                    int32_t l_1117 = 0xBEF95915L;
                    uint32_t l_1209 = 0xC059AFB5L;
                    int8_t l_1212 = 0L;
                    if ((g_1072 , (safe_add_func_int64_t_s_s((l_1127 = (l_1080 = (safe_mod_func_uint16_t_u_u((safe_rshift_func_uint8_t_u_s(((l_1080 && (safe_sub_func_uint8_t_u_u((l_1099++), (0x49L ^ (((((safe_mod_func_int16_t_s_s((safe_sub_func_uint32_t_u_u((((p_62 = (safe_mul_func_uint16_t_u_u((((safe_lshift_func_int8_t_s_s((safe_add_func_uint8_t_u_u(((l_595 &= (l_1080 , ((l_1112 , ((((safe_mod_func_uint8_t_u_u((g_1118++), l_513)) < (safe_add_func_uint32_t_u_u((safe_lshift_func_uint16_t_u_u((l_1125 = (g_354 != (l_651 < g_1035))), 9)), 8L))) < 0x1B04L) ^ (-3L))) != p_62))) < 1L), p_63)), g_760)) ^ l_482) & 2L), 3UL))) < 0xB2EBA80E7D0E7089LL) || p_62), 4294967295UL)), (-1L))) > g_319) , p_63) | p_63) ^ l_1079))))) == p_63), 5)), g_355)))), g_264))))
                    {
                        uint32_t l_1165 = 0x0B34A12CL;
                        g_389 |= (safe_sub_func_int16_t_s_s(((safe_mul_func_int16_t_s_s(((safe_mul_func_uint16_t_u_u((((++g_1135) == (safe_add_func_int8_t_s_s(0x35L, ((safe_unary_minus_func_int16_t_s((safe_mul_func_int16_t_s_s((g_1071 &= ((((safe_sub_func_uint8_t_u_u((safe_add_func_uint32_t_u_u(l_1116, (l_1166 = (l_513 || (safe_sub_func_int8_t_s_s((safe_div_func_int16_t_s_s(0L, p_62)), ((safe_lshift_func_int8_t_s_u(((g_360 < ((l_559 >= (((safe_mod_func_uint16_t_u_u(((((((safe_lshift_func_uint16_t_u_u((safe_div_func_uint16_t_u_u((safe_rshift_func_uint16_t_u_u(((safe_rshift_func_int16_t_s_s(((safe_div_func_uint64_t_u_u((l_654 = 0x43D6856E3AD3D6F1LL), 0x412393B936512728LL)) && 0xCBL), g_227)) ^ 0xD43DL), 1)), p_62)), 1)) & 7UL) && g_129) >= p_63) && 255UL) | g_588), 1UL)) == 1L) , l_1125)) < 0x7ED42B4A4540C12ALL)) || p_63), p_62)) && l_1165))))))), g_567)) , p_63) > g_935) , 1L)), l_1116)))) & 0x194ADA2ABA59FC54LL)))) | (-1L)), l_1125)) && g_1082), l_769)) , 0L), g_1081));
                        l_654 = ((((safe_rshift_func_uint16_t_u_u(((l_1080 <= (safe_add_func_uint64_t_u_u((0x4FL & ((safe_div_func_uint16_t_u_u(((safe_mul_func_int8_t_s_s(((((0xA6L >= g_41) >= ((safe_rshift_func_int16_t_s_s((l_1127 = (g_485 < ((l_513 | (l_1179 ^ (safe_lshift_func_uint16_t_u_s((!(safe_add_func_uint32_t_u_u((((p_62 ^ ((((safe_div_func_uint8_t_u_u((0x96A521F1L <= 6L), g_355)) && g_1081) && 246UL) && p_62)) && 0x8CL) || l_1117), g_261))), g_1135)))) && 0xFEFF573CF0C660DALL))), 2)) && 1UL)) != l_1098) & 6L), g_449)) == l_1080), l_734)) != 1UL)), l_559))) >= (-1L)), l_563)) , 0x1.Dp+1) >= 0x0.Fp-1) != 0x6.5p+1);
                        l_1098 = 0x7.Ap+1;
                        if (l_1117)
                            break;
                    }
                    else
                    {
                        uint32_t l_1187 = 0x8F30702DL;
                        ++l_1187;
                        l_592 |= ((((l_653 = (safe_add_func_uint16_t_u_u((safe_mod_func_uint32_t_u_u(0xBABDB503L, (safe_add_func_int16_t_s_s((~p_63), (g_8 | (!(safe_sub_func_uint8_t_u_u((++g_1200), (((g_354 = ((+l_513) , (!(0x743232E1AA177971LL & l_560)))) | ((l_734 , (safe_mul_func_uint16_t_u_u((g_448 ^= ((((p_62 = p_62) & (p_63 >= (-1L))) == 0x2330E4B8A98D7280LL) != p_63)), l_1209))) >= g_1033)) <= (-6L)))))))))), g_650))) & l_1115) ^ p_63) == l_1127);
                        return p_63;
                    }
                    for (l_1117 = 0; (l_1117 <= (-30)); l_1117--)
                    {
                        float l_1230 = 0x8.25E55Ap-21;
                        int32_t l_1231 = 0x2710D1E7L;
                        int32_t l_1233 = 0xF04517ABL;
                        ++l_1213;
                        g_1216--;
                        g_389 |= (((0x2773E334L == l_734) <= (safe_mod_func_uint64_t_u_u((safe_rshift_func_int8_t_s_u(p_62, 1)), (safe_add_func_uint32_t_u_u((l_595 <= p_63), ((((safe_sub_func_float_f_f(((((((g_1070 &= l_1112) < (++l_1234)) & ((p_63 , g_148) && (+((safe_mod_func_uint32_t_u_u((safe_lshift_func_int8_t_s_s((l_1127 | g_41), l_654)), l_1231)) != 2L)))) , p_63) >= p_63) , l_1080), 0x0.2FF677p-78)) != l_1228) , 0UL) , g_997)))))) <= g_997);
                    }
                    if (p_62)
                        break;
                    for (g_1082 = 0; (g_1082 != 51); ++g_1082)
                    {
                        if (l_882)
                            break;
                        if (p_62)
                            continue;
                        p_62 ^= g_80;
                    }
                }
                l_592 = p_62;
            }
            else
            {
                int16_t l_1253 = 0x61EFL;
                uint8_t l_1255 = 4UL;
                const int32_t l_1295 = 1L;
                int32_t l_1298 = 1L;
                int32_t l_1301 = 0x9EB8888DL;
                for (g_148 = 0; (g_148 != 39); g_148 = safe_add_func_uint32_t_u_u(g_148, 1))
                {
                    int8_t l_1252 = 0xD4L;
                    for (l_1021 = (-29); (l_1021 > 58); l_1021 = safe_add_func_uint8_t_u_u(l_1021, 2))
                    {
                        return p_62;
                    }
                    g_354 = ((((g_448 |= (safe_lshift_func_int8_t_s_s((!l_1042), ((((g_997 < (+g_760)) ^ (p_62 && (l_1255--))) , (g_80 ^= (safe_add_func_uint8_t_u_u((((g_354 && p_62) , (safe_sub_func_uint64_t_u_u((l_482 = p_63), (safe_mul_func_int8_t_s_s((safe_mul_func_int8_t_s_s(((((l_560 = (safe_rshift_func_uint16_t_u_u(p_62, ((safe_mod_func_uint8_t_u_u(((safe_rshift_func_int8_t_s_u((safe_lshift_func_int8_t_s_s(g_1274, 3)), g_234)) & g_354), p_62)) > p_62)))) | 65532UL) != 0UL) || g_261), g_1071)), p_63))))) != p_62), p_63)))) & g_389)))) > 0x8F1022855BE9D5FDLL) >= p_62) == g_355);
                    for (g_655 = (-2); (g_655 >= 31); g_655 = safe_add_func_uint64_t_u_u(g_655, 9))
                    {
                        int32_t l_1283 = (-3L);
                        g_354 = (safe_mod_func_uint32_t_u_u(((safe_mul_func_int8_t_s_s(((safe_add_func_int16_t_s_s(g_227, l_1283)) <= p_62), l_1045)) != l_1234), (safe_mul_func_int8_t_s_s((((p_62 <= (safe_lshift_func_uint8_t_u_u((((safe_add_func_uint32_t_u_u((!(safe_rshift_func_int16_t_s_u((l_1295 && (safe_add_func_uint32_t_u_u((l_1298 |= l_1253), (l_1301 = (safe_add_func_int16_t_s_s(((g_1034 |= g_1274) , l_1252), g_1033)))))), l_1125))), g_389)) != 0L) || p_63), l_1252))) > p_63) > 0xEB05L), g_319))));
                    }
                    p_62 = (safe_mod_func_int8_t_s_s(((0xDFA141A37CC4B943LL ^ g_568) >= (((safe_add_func_uint16_t_u_u((safe_unary_minus_func_uint64_t_u(((safe_add_func_int32_t_s_s((safe_mul_func_uint16_t_u_u(g_710, l_1252)), (p_62 , (((p_62 & ((safe_div_func_int64_t_s_s((l_594 = (safe_lshift_func_int8_t_s_u(0L, ((g_1070 = 0x9FL) != l_1079)))), p_63)) | p_63)) , l_1252) , g_572)))) | g_1200))), 0x5755L)) ^ 0xD1EAL) , 0UL)), p_62));
                }
                l_654 = l_559;
            }
            g_448 = 0x486F2DA7L;
            for (l_559 = 0; (l_559 != 28); l_559++)
            {
                const int32_t l_1330 = 0x144B0431L;
                uint8_t l_1332 = 5UL;
                const uint16_t l_1353 = 65528UL;
                if (g_354)
                {
                    return p_62;
                }
                else
                {
                    uint64_t l_1335 = 0x97BDE3BA42C78C8DLL;
                    int32_t l_1338 = (-1L);
                    int32_t l_1339 = 1L;
                    if ((safe_add_func_int64_t_s_s((((l_1323 || (0xF2L && 0xC5L)) != p_63) & (g_354 = (((!0x2DL) == ((0x61L || ((+((-1L) || ((safe_sub_func_int16_t_s_s(0x301EL, l_1330)) && p_63))) >= 0L)) | l_651)) >= 0x4CE2L))), g_519)))
                    {
                        int32_t l_1331 = 1L;
                        l_1332++;
                    }
                    else
                    {
                        l_1335--;
                    }
                    g_1340++;
                }
                g_348 = ((((safe_div_func_int32_t_s_s((l_1127 & (p_62 < ((l_1134 = (safe_div_func_int8_t_s_s(0xB9L, ((((-4L) >= (safe_div_func_uint16_t_u_u(((safe_mod_func_int64_t_s_s((safe_mod_func_int8_t_s_s(((g_1200 & (l_594 |= g_997)) , g_41), l_1353)), ((3L <= g_360) ^ l_1032))) > 0UL), g_710))) <= l_654) , l_1330)))) & g_811))), 1UL)) > 0UL) , g_41) > l_1234);
                p_61 = (safe_div_func_float_f_f((-(safe_mul_func_float_f_f(((safe_sub_func_float_f_f(l_882, (l_1330 , (l_769 , (p_62 , ((((l_1080 < (((p_63 , (0x0.8p-1 < p_62)) > ((safe_lshift_func_uint8_t_u_s(l_1330, 3)) , 0x2.7F124Ap+58)) != g_234)) >= g_1034) != 0x7.3F8556p-6) == p_62)))))) >= g_787), 0x0.EA4B7Cp-86))), l_1332));
            }
            g_389 = l_595;
        }
    }
    else
    {
        uint16_t l_1363 = 0x04BFL;
        l_1363++;
    }
    for (g_1118 = (-8); (g_1118 == 27); g_1118 = safe_add_func_int32_t_s_s(g_1118, 2))
    {
        int16_t l_1376 = 1L;
        int32_t l_1382 = 0x5AE513CCL;
        g_389 = (0xEF14L <= ((safe_add_func_uint8_t_u_u((safe_add_func_uint16_t_u_u(((safe_unary_minus_func_int16_t_s(((!((((safe_sub_func_uint16_t_u_u(p_63, g_261)) > l_1376) , 0L) , ((safe_lshift_func_int8_t_s_u((safe_rshift_func_int8_t_s_s(l_1381, p_63)), (((l_1382 , (g_1200 = p_62)) , 65535UL) != (-2L)))) <= l_1229))) , g_80))) , 65528UL), 0xDAEEL)), 0x64L)) , g_319));
        for (g_1081 = 8; (g_1081 == 13); g_1081 = safe_add_func_uint8_t_u_u(g_1081, 7))
        {
            uint64_t l_1385 = 0x26C969038D5C042ELL;
            return l_1385;
        }
        l_1134 = ((~(((~p_62) | (1UL ^ (safe_sub_func_uint64_t_u_u(g_8, ((g_787 , (l_1382 = g_449)) > l_1376))))) && 0xE9BBF2F9L)) | (safe_add_func_int8_t_s_s(l_1376, (((1L < g_1135) <= g_568) && g_1216))));
    }
    l_592 = (safe_mod_func_uint16_t_u_u((g_148 && (0x2DF290F0L == (((l_594 = ((g_448 |= ((((safe_div_func_int8_t_s_s((l_482 = (((((p_62 | p_63) < (safe_div_func_uint8_t_u_u(((+(p_62 > (l_595 = ((safe_mod_func_uint16_t_u_u((((safe_sub_func_uint32_t_u_u((g_787 >= (safe_sub_func_int32_t_s_s((((safe_rshift_func_uint8_t_u_u(l_1407, 4)) | (((safe_div_func_uint64_t_u_u(((safe_mul_func_uint16_t_u_u((g_389 = (safe_lshift_func_uint8_t_u_s((((safe_rshift_func_uint8_t_u_u(0xE5L, 4)) >= ((l_1228 = (l_1134 = p_62)) == g_586)) & 0xD0L), 1))), l_1021)) & 0xAF26L), p_62)) >= 5UL) != l_592)) < g_572), 0UL))), 7UL)) || g_261) >= g_567), 65531UL)) < g_567)))) <= 4294967295UL), p_63))) && g_239) & g_1033) | 1UL)), 0x2EL)) > l_1234) || l_1228) >= p_62)) == l_769)) && g_227) >= g_567))), g_8));
    return g_760;
}
int32_t func_67(uint8_t p_68, int32_t p_69, int32_t p_70, uint16_t p_71)
{
    uint32_t l_486 = 0xB66F0254L;
    int32_t l_487 = 0x7B383B7CL;
    l_487 = l_486;
    return g_120;
}
uint16_t func_76(uint32_t p_77)
{
    float l_97 = (-0x4.Bp-1);
    int32_t l_101 = (-7L);
    int32_t l_122 = (-2L);
    int16_t l_388 = 8L;
    int8_t l_390 = 0x39L;
    int32_t l_446 = 0L;
    uint64_t l_456 = 1UL;
    for (p_77 = 0; (p_77 != 56); p_77 = safe_add_func_int16_t_s_s(p_77, 4))
    {
        int32_t l_98 = 0xB1310F07L;
        int32_t l_117 = 0xD49A337BL;
        float l_119 = 0xF.190218p+35;
        const int32_t l_121 = 0x943E1243L;
        int32_t l_349 = 0xF89D8E52L;
        int64_t l_369 = (-2L);
        g_80--;
        if (((safe_mul_func_int16_t_s_s((func_85(((l_122 &= ((safe_sub_func_int64_t_s_s((((g_120 &= (safe_div_func_uint64_t_u_u(((g_41 < ((safe_mul_func_uint16_t_u_u(((l_98 = g_80) , (safe_rshift_func_int16_t_s_u((l_101 ^ l_101), l_98))), (!(((safe_mod_func_int64_t_s_s((safe_sub_func_uint16_t_u_u((safe_rshift_func_int8_t_s_u((p_77 != l_101), 5)), g_8)), (safe_add_func_int64_t_s_s(((safe_div_func_int16_t_s_s((l_117 = ((safe_add_func_int8_t_s_s(((safe_mod_func_int32_t_s_s(p_77, l_117)) >= 65533UL), p_77)) <= g_8)), l_101)) <= g_80), g_8)))) , g_8) || g_80)))) == 0L)) >= p_77), g_80))) || p_77) || l_98), l_121)) , l_101)) && g_80), p_77, l_101, p_77, g_80) || p_77), p_77)) , l_98))
        {
            uint64_t l_320 = 18446744073709551610UL;
            int32_t l_347 = 0x25A8C6FEL;
            int32_t l_350 = 0x324E5552L;
            for (g_264 = 27; (g_264 == (-22)); g_264--)
            {
                int32_t l_306 = 0x3A2BD98AL;
                int32_t l_318 = (-1L);
                l_350 &= (g_80 = (l_117 = (safe_mul_func_int16_t_s_s((safe_sub_func_int32_t_s_s(l_122, g_80)), (l_306 < (safe_lshift_func_uint8_t_u_s((!((safe_mul_func_uint8_t_u_u((l_101 = ((l_349 &= ((safe_div_func_int8_t_s_s(((safe_rshift_func_uint16_t_u_s(((safe_sub_func_uint16_t_u_u((((++l_320) && ((safe_mod_func_int32_t_s_s((safe_mul_func_int16_t_s_s(((~(l_347 ^= (((safe_add_func_uint16_t_u_u(g_330, (((safe_rshift_func_uint16_t_u_u(p_77, ((l_318 ^= (safe_mul_func_int16_t_s_s((0xD5L < ((safe_add_func_uint32_t_u_u(((safe_rshift_func_uint16_t_u_s((safe_mul_func_uint8_t_u_u(((safe_div_func_uint16_t_u_u(l_320, g_264)) , (((safe_mod_func_int8_t_s_s((safe_mod_func_int64_t_s_s(l_117, l_101)), g_264)) == 0x24F2782AL) <= g_234)), 0x8EL)), 5)) <= l_101), p_77)) != p_77)), l_306))) | 0x55FB7927L))) ^ p_77) <= 0xA2072C5EL))) <= 0x7CL) <= 7UL))) >= 0x3D015D56L), 0xDAACL)), g_153)) != g_264)) & (-10L)), 1UL)) < (-3L)), 7)) >= 0x5479E039L), g_148)) == (-1L))) == p_77)), 255UL)) && g_239)), 5)))))));
            }
            l_101 = (l_122 = ((0xF8L <= (+((safe_rshift_func_uint8_t_u_u((++g_355), 4)) ^ (safe_lshift_func_uint8_t_u_u(p_77, g_360))))) != (safe_mod_func_uint64_t_u_u((p_77 != l_121), (((safe_mul_func_float_f_f(l_350, (safe_sub_func_float_f_f((((safe_add_func_uint16_t_u_u(l_369, l_320)) , (((((safe_mul_func_int8_t_s_s(0xC0L, 0xEFL)) != g_41) ^ p_77) , 8L) , g_354)) < g_360), g_330)))) < 0x0.6p+1) , p_77)))));
        }
        else
        {
            int64_t l_372 = 1L;
            int32_t l_391 = (-4L);
            l_372 ^= 0x9176EC82L;
            l_391 ^= (safe_rshift_func_int16_t_s_u(((((-8L) <= ((p_77 & (((safe_add_func_uint8_t_u_u(((g_319 | (~g_354)) == (0x236D5A78L > (safe_div_func_uint64_t_u_u((((l_349 = (safe_lshift_func_int8_t_s_u((((safe_sub_func_uint16_t_u_u((safe_sub_func_uint16_t_u_u((g_355 &= 0xAEBFL), p_77)), (((l_117 ^= (l_101 = p_77)) & (safe_sub_func_int8_t_s_s((l_122 &= ((g_389 &= (l_388 = (l_372 & 0x73L))) || 0x6EL)), g_148))) && p_77))) > 6L) && 1UL), 3))) != 0x7F2A8BBF57C44D82LL) < 0x063B94F89951ACACLL), g_234)))), 0UL)) > 0x8C50790A60CB00EDLL) , l_390)) , (-9L))) != 0x632FL) >= g_330), l_390));
        }
        l_117 = (((3UL && 0xCC73E7C29183A3A1LL) == (p_77 >= (safe_mul_func_uint8_t_u_u(((!(g_261 || (0xC1L < (g_389 |= ((l_122 & l_121) , (((((l_98 && 2L) , (-2L)) & g_354) == g_148) >= 0x5C82L)))))) > g_264), (-5L))))) <= p_77);
    }
    if ((safe_div_func_int32_t_s_s(l_388, (safe_mul_func_int8_t_s_s((((safe_add_func_int32_t_s_s((safe_mul_func_int8_t_s_s((safe_div_func_int16_t_s_s((0x78A79BD2L >= l_388), 6UL)), 0x65L)), p_77)) != (((safe_lshift_func_uint16_t_u_u((g_261 = ((safe_rshift_func_int8_t_s_s(((((l_122 ^= l_388) < (0xC7L & (safe_mul_func_int8_t_s_s(l_390, g_239)))) , l_388) & 251UL), 4)) , g_120)), g_355)) ^ g_355) == p_77)) ^ l_388), l_388)))))
    {
        uint8_t l_416 = 255UL;
        int32_t l_445 = 0x7B1607F9L;
        int32_t l_447 = 0x74F26821L;
        int32_t l_455 = 0x79061F16L;
        g_264 = l_388;
        l_101 = ((safe_sub_func_uint64_t_u_u((((l_388 & (!l_416)) && ((safe_rshift_func_uint16_t_u_u((safe_add_func_int32_t_s_s(((l_416 < (((safe_mul_func_uint16_t_u_u(((p_77 >= (safe_add_func_int16_t_s_s((safe_mod_func_uint16_t_u_u((((p_77 ^ l_388) || g_354) || (((-9L) < p_77) >= (-9L))), p_77)), g_80))) || 1L), l_416)) < l_122) > 0x10L)) , l_390), g_234)), l_390)) <= 4294967295UL)) != (-2L)), 18446744073709551610UL)) , g_227);
        g_152 = ((-0x1.Cp-1) != ((((l_416 != (safe_div_func_float_f_f(g_152, ((g_129 >= (safe_mul_func_float_f_f((safe_div_func_float_f_f((((l_455 ^= (((p_77 = p_77) & (safe_mul_func_int8_t_s_s((l_445 = (g_354 == (safe_mod_func_int32_t_s_s(g_153, ((l_101 = (safe_lshift_func_uint8_t_u_s(((safe_mod_func_int32_t_s_s((g_389 = (l_122 | (safe_sub_func_int64_t_s_s((((((--g_449) && ((safe_lshift_func_uint16_t_u_s(0xE98CL, 10)) || l_122)) < l_388) != (-4L)) && g_389), l_447)))), 0xEA9A48CDL)) && 0x62A7034FD7B60723LL), 0))) || g_448))))), 252UL))) < g_264)) , p_77) != l_456), 0x3.2023E9p-56)), (-0x1.Bp+1)))) > 0x9.Ep-1)))) >= l_456) < (-0x1.7p-1)) >= l_456));
    }
    else
    {
        uint32_t l_469 = 0x880AF4A3L;
        int32_t l_477 = 0xB848DC90L;
        int32_t l_478 = 0x950AC346L;
        l_446 &= ((safe_add_func_uint64_t_u_u(0x3DE0F676D8D1D656LL, (((safe_mod_func_uint32_t_u_u(((((0x5EL == (safe_mod_func_int8_t_s_s((g_389 &= (safe_rshift_func_int8_t_s_u(0x1AL, (safe_add_func_int8_t_s_s(0x14L, ((safe_rshift_func_int16_t_s_s((9UL <= g_227), l_469)) == (l_478 = (((((safe_lshift_func_int16_t_s_s((0x4FL <= ((((l_477 = (!(((safe_sub_func_float_f_f((safe_add_func_float_f_f(0x0.B0799Fp-3, (-0x1.Cp+1))), p_77)) >= l_122) , 0x55L))) != p_77) , 0x69774912L) ^ l_469)), 0)) | l_101) , 0xFDL) < p_77) ^ 251UL)))))))), l_469))) >= 0x5634L) , g_264) >= p_77), g_41)) , g_354) ^ g_448))) , l_390);
    }
    return l_446;
}
int8_t func_85(int32_t p_86, const uint32_t p_87, int8_t p_88, uint16_t p_89, uint8_t p_90)
{
    uint32_t l_128 = 18446744073709551615UL;
    int32_t l_130 = 0x8D8AE6FBL;
    int32_t l_135 = 0x1934DB4AL;
    float l_197 = 0x0.8p-1;
    int32_t l_198 = 0L;
    uint64_t l_199 = 0x9A001A3C86066615LL;
    int8_t l_209 = 0L;
    int16_t l_210 = 0x0BCFL;
    int8_t l_274 = 0x79L;
    uint8_t l_297 = 0x36L;
    int64_t l_299 = (-1L);
    l_135 = (((safe_rshift_func_int16_t_s_u(g_8, 8)) >= (+p_88)) && (safe_mul_func_uint16_t_u_u(g_80, (((l_130 = (g_129 &= l_128)) > g_80) != (((~((safe_rshift_func_int8_t_s_u(0xBFL, 2)) >= (((((g_80 , p_88) , (-(0x7.B7884Fp+48 == 0xF.6F3B3Ep-73))) <= g_72) , l_128) , g_120))) < 0x5585C014L) >= 0x7424L)))));
    for (p_88 = (-26); (p_88 <= 19); p_88++)
    {
        int64_t l_142 = 0x6A61002F449D34E1LL;
        int32_t l_151 = 0x7F353C28L;
        uint8_t l_196 = 251UL;
        int32_t l_200 = 0x642AB698L;
        g_153 = (((l_151 = (safe_div_func_int16_t_s_s((safe_div_func_uint16_t_u_u(((l_130 = (l_142 > g_80)) >= 0UL), (safe_unary_minus_func_uint32_t_u(((safe_lshift_func_int16_t_s_u((l_135 ^= ((((((((l_128 > ((g_148 = g_80) || g_129)) & 0UL) >= ((safe_lshift_func_uint16_t_u_u((0x7D1F0300625CAFD9LL | 0xBC35819B780A7C56LL), g_41)) , p_86)) & 7L) < p_89) & 0x60488F66F91BAA84LL) == l_128) & g_129)), 11)) && p_89))))), p_90))) , g_129) || 0x86AF607FL);
        l_200 &= (safe_sub_func_uint16_t_u_u((g_148 <= (safe_div_func_uint16_t_u_u(g_80, (safe_div_func_uint64_t_u_u((safe_sub_func_uint64_t_u_u(((safe_sub_func_uint8_t_u_u((((l_198 ^= (safe_add_func_uint64_t_u_u(p_87, (((safe_lshift_func_int8_t_s_s(p_89, 1)) ^ (safe_mul_func_uint8_t_u_u((0xBA37D4A057597B35LL | (safe_add_func_int8_t_s_s((((safe_mod_func_int16_t_s_s(((((safe_add_func_uint64_t_u_u(((+(safe_mod_func_int8_t_s_s(l_142, ((l_135 = (safe_add_func_uint16_t_u_u(p_89, (safe_sub_func_int32_t_s_s((safe_mod_func_uint64_t_u_u((g_41 & ((((safe_add_func_uint32_t_u_u((((((safe_mul_func_uint16_t_u_u((safe_lshift_func_int16_t_s_u((p_86 ^= ((l_130 = (safe_mod_func_int32_t_s_s(0xA81BD54BL, p_87))) && l_128)), l_142)), p_88)) >= 0x4FL) != l_135) , g_129) == p_87), l_196)) == 9L) , l_130) < 2UL)), l_196)), 1L))))) , g_120)))) < l_128), p_87)) > g_41) == 0x48BAA0A5L) <= g_120), g_120)) , p_90) < l_196), p_90))), 0xAAL))) != g_120)))) | l_142) == 0x459814C7L), g_80)) | l_151), l_199)), l_142))))), g_41));
        p_86 &= 0xF897C6CAL;
    }
    if (((safe_mul_func_uint16_t_u_u(p_88, ((safe_mod_func_uint8_t_u_u(((g_129 & p_87) | (l_130 = ((l_135 > ((safe_mul_func_uint16_t_u_u(g_129, (l_135 | ((p_89 |= 1UL) || (0L & ((safe_mul_func_uint8_t_u_u(((l_209 != 7L) && (-5L)), l_209)) , g_80)))))) != 250UL)) | p_86))), l_210)) <= g_129))) | p_86))
    {
        int16_t l_223 = (-1L);
        int32_t l_224 = 0x04BF6FAEL;
        int32_t l_225 = 0x8E06A8B3L;
        int32_t l_226 = 0x37F1ACA1L;
        uint32_t l_259 = 1UL;
        g_239 = ((safe_sub_func_uint32_t_u_u((safe_rshift_func_int16_t_s_u((((l_130 = (safe_rshift_func_int8_t_s_s(((p_87 || ((g_153 , 0x31L) == (p_90 & (safe_mul_func_int16_t_s_s((p_86 = ((safe_sub_func_uint64_t_u_u((safe_rshift_func_int16_t_s_u(3L, (g_227++))), (0x417FL > (safe_add_func_int8_t_s_s(0x0BL, ((l_224 = ((safe_lshift_func_int16_t_s_s((g_234 ^= p_89), 8)) != (safe_lshift_func_uint16_t_u_u((safe_rshift_func_uint8_t_u_s((1UL > 9UL), 1)), p_86)))) && 0xA9L)))))) && l_135)), g_120))))) != g_80), l_198))) & p_90) > p_90), 14)), 0x10FA4C86L)) , l_210);
        g_261 &= ((l_225 = g_8) == (safe_sub_func_int32_t_s_s(((((safe_mul_func_int16_t_s_s(p_87, ((safe_sub_func_uint8_t_u_u(((p_88 == ((safe_lshift_func_uint8_t_u_s((+(252UL > 0xDDL)), ((safe_rshift_func_int16_t_s_s((g_120 & g_129), (l_130 |= (((l_198 |= ((safe_rshift_func_uint16_t_u_s((3L > (((safe_mod_func_uint64_t_u_u((safe_sub_func_uint64_t_u_u(((safe_add_func_int16_t_s_s(1L, 0x1E6FL)) >= l_210), l_128)), l_223)) , g_148) || g_227)), l_135)) , g_153)) & p_87) || g_234)))) | l_223))) , l_259)) < 0x38L), 0x0EL)) > p_89))) && (-3L)) != p_87) ^ p_87), (-1L))));
        for (p_88 = 0; (p_88 < (-21)); p_88--)
        {
            g_264 |= p_89;
        }
    }
    else
    {
        float l_295 = 0x1.6EFC97p-80;
        uint32_t l_296 = 4294967290UL;
        int32_t l_298 = 0x9EB641ACL;
        l_298 = (l_199 == (safe_add_func_float_f_f((safe_div_func_float_f_f(0xC.CBAA57p+92, (!(safe_mul_func_float_f_f(p_90, ((safe_div_func_float_f_f(0x3.Ap+1, ((g_118 = ((l_274 >= ((safe_add_func_float_f_f((safe_div_func_float_f_f(((((safe_lshift_func_int8_t_s_s((safe_unary_minus_func_int16_t_s((((safe_add_func_uint8_t_u_u((safe_mod_func_uint32_t_u_u(((((((safe_mul_func_int8_t_s_s((l_135 , p_89), ((safe_add_func_int8_t_s_s((+(safe_add_func_uint32_t_u_u((((g_227 && ((safe_mul_func_uint16_t_u_u((((((g_120 , l_296) && l_128) ^ p_87) >= (-1L)) == g_8), 65532UL)) & p_90)) || p_86) , l_210), 0x7E8E832CL))), p_86)) ^ p_86))) >= p_87) & l_209) >= 0xF839L) & 0x38FAA3ACL) > 0x075960B8L), g_153)), 9UL)) < g_80) ^ g_234))), l_135)) , p_89) >= (-0x7.0p-1)) <= 0x3.177069p+65), l_130)), 0x1.3p-1)) < 0x6.CF389Dp+12)) > p_88)) != l_297))) >= 0x1.1p-1)))))), l_296)));
        g_261 ^= l_299;
    }
    return p_87;
}
int main (void)
{
    int print_hash_value = 0;
    platform_main_begin();
    crc32_gentab();
    func_1();
    transparent_crc(g_8, print_hash_value);
    transparent_crc(g_20, print_hash_value);
    transparent_crc(g_41, print_hash_value);
    
    transparent_crc(g_80, print_hash_value);
    
    transparent_crc(g_120, print_hash_value);
    transparent_crc(g_129, print_hash_value);
    transparent_crc(g_148, print_hash_value);
    
    transparent_crc(g_153, print_hash_value);
    
    transparent_crc(g_227, print_hash_value);
    transparent_crc(g_234, print_hash_value);
    transparent_crc(g_239, print_hash_value);
    
    transparent_crc(g_261, print_hash_value);
    transparent_crc(g_264, print_hash_value);
    transparent_crc(g_319, print_hash_value);
    transparent_crc(g_330, print_hash_value);
    
    transparent_crc(g_354, print_hash_value);
    transparent_crc(g_355, print_hash_value);
    transparent_crc(g_360, print_hash_value);
    transparent_crc(g_389, print_hash_value);
    transparent_crc(g_448, print_hash_value);
    transparent_crc(g_449, print_hash_value);
    
    transparent_crc(g_485, print_hash_value);
    transparent_crc(g_519, print_hash_value);
    transparent_crc(g_567, print_hash_value);
    transparent_crc(g_568, print_hash_value);
    transparent_crc(g_569, print_hash_value);
    transparent_crc(g_571, print_hash_value);
    transparent_crc(g_572, print_hash_value);
    transparent_crc(g_586, print_hash_value);
    transparent_crc(g_588, print_hash_value);
    transparent_crc(g_599, print_hash_value);
    transparent_crc(g_650, print_hash_value);
    transparent_crc(g_655, print_hash_value);
    transparent_crc(g_659, print_hash_value);
    transparent_crc(g_710, print_hash_value);
    transparent_crc(g_760, print_hash_value);
    transparent_crc(g_787, print_hash_value);
    transparent_crc(g_811, print_hash_value);
    transparent_crc(g_935, print_hash_value);
    transparent_crc(g_997, print_hash_value);
    transparent_crc(g_1033, print_hash_value);
    transparent_crc(g_1034, print_hash_value);
    transparent_crc(g_1035, print_hash_value);
    transparent_crc(g_1070, print_hash_value);
    transparent_crc(g_1071, print_hash_value);
    transparent_crc(g_1072, print_hash_value);
    transparent_crc(g_1081, print_hash_value);
    transparent_crc(g_1082, print_hash_value);
    transparent_crc(g_1118, print_hash_value);
    transparent_crc(g_1135, print_hash_value);
    transparent_crc(g_1200, print_hash_value);
    transparent_crc(g_1216, print_hash_value);
    transparent_crc(g_1254, print_hash_value);
    transparent_crc(g_1274, print_hash_value);
    transparent_crc(g_1340, print_hash_value);
    transparent_crc(g_1486, print_hash_value);
    transparent_crc(g_1487, print_hash_value);
    transparent_crc(g_1488, print_hash_value);
    
    transparent_crc(g_1494, print_hash_value);
    transparent_crc(g_1523, print_hash_value);
    
    transparent_crc(g_1534, print_hash_value);
    transparent_crc(g_1537, print_hash_value);
    transparent_crc(g_1540, print_hash_value);
    transparent_crc(g_1719, print_hash_value);
    transparent_crc(g_1722, print_hash_value);
    transparent_crc(g_1764, print_hash_value);
    transparent_crc(g_1853, print_hash_value);
    transparent_crc(g_1894, print_hash_value);
    transparent_crc(g_1895, print_hash_value);
    transparent_crc(g_1913, print_hash_value);
    transparent_crc(g_1949, print_hash_value);
    
    transparent_crc(g_1953, print_hash_value);
    transparent_crc(g_1958, print_hash_value);
    transparent_crc(g_2014, print_hash_value);
    transparent_crc(g_2040, print_hash_value);
    transparent_crc(g_2061, print_hash_value);
    transparent_crc(g_2134, print_hash_value);
    transparent_crc(g_2161, print_hash_value);
    transparent_crc(g_2177, print_hash_value);
    transparent_crc(g_2178, print_hash_value);
    transparent_crc(g_2230, print_hash_value);
    transparent_crc(g_2232, print_hash_value);
    transparent_crc(g_2305, print_hash_value);
    transparent_crc(g_2327, print_hash_value);
    transparent_crc(g_2366, print_hash_value);
    transparent_crc(g_2376, print_hash_value);
    
    transparent_crc(g_2505, print_hash_value);
    transparent_crc(g_2570, print_hash_value);
    transparent_crc(g_2678, print_hash_value);
    transparent_crc(g_2679, print_hash_value);
    transparent_crc(g_2780, print_hash_value);
    
    transparent_crc(g_2814, print_hash_value);
    transparent_crc(g_2815, print_hash_value);
    transparent_crc(g_2837, print_hash_value);
    transparent_crc(g_2838, print_hash_value);
    transparent_crc(g_2866, print_hash_value);
    
    transparent_crc(g_2869, print_hash_value);
    transparent_crc(g_2870, print_hash_value);
    transparent_crc(g_2972, print_hash_value);
    platform_main_end(crc32_context ^ 0xFFFFFFFFUL, print_hash_value);
    return (unsigned char)(crc32_context);
}
