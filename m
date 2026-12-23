Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC72606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 15:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ComxD26F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIs44H6b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vaXwx7GvFVV0KddWd00fJQo8Lf6mFWx66WmXASCcizo=; b=ComxD26FQdvahg
	Dr+/VPy9BJ++d80Ub19/zSmOs62wyH47PhbaPYoFLTSRzVG2ty4Ur5M0ukUFMNPRRvZ5XDUVdyCJ4
	XFZ0orp2Tu8ydKah/WebMrVysB8LyO9z+1sNuSUyZ5IJJUaXSPl4mGTqDM3DrKwGBEhFiHLSxbdB/
	MiXJQ5xL0y9rN8v7RjdaRqdVsWz+muiWicsY1QUXIbq+37Bj6FVGrKkMsEXn6DkyNN7L4+moKjgZ1
	/0XZW4sFDy/b0EO92oaMaEMZHXcbwo/8KvuQfn1By5Idti5vNpD/sZio9rDW+bZJdCPdAdcSjCWGF
	dMPSL/wVM4GOjouwSs8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNt8-0000000Dh7Z-2GBv;
	Wed, 23 Dec 2026 15:04:22 +0000
Received: from mail-yx2-x04.google.com ([2607:f8b0:4864:41::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNt4-0000000Dh6p-2KTj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 15:04:20 +0000
Received: by mail-yx2-x04.google.com with SMTP id 00721157ae682-8b90929cf7bso4868127b3.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 07:04:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798038256; cv=none;
        d=google.com; s=arc-20260327;
        b=fazDyD1fP2TkdilZO3VLMwgqjtx/UZMQ6i9NgP2/7igGJHLrXLg1JyGlmWKaToHt1D
         Ls7Fs5nO2FkAabeY/y0FEdCerFbzKgmooJrUShsA74TOqfPMW3bORZqJjqPsYDmTZf4K
         HY6SA3VRR+ZGGg0De8ttkVOE5NWClW4bUKChJukcfskM8P0DO1Q5quZt9/AG3wCre4Dt
         bPsskVUGMkB8rOBWoMhPFggV7315rzCDJscTWISbZDVnIC8WlZCnr8XWjgBiCyJokAyR
         aHdXjPKyEJYhvj1rXifyUdDJHGCB+XGov89p+QrWtokbn8M4vGeHa7Y0gqrtJSstMe1s
         AQhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vaXwx7GvFVV0KddWd00fJQo8Lf6mFWx66WmXASCcizo=;
        fh=V4qvL9TM+XcJ+527VxgZHyKv0sJFPUtZ1xR2c7ZwOn4=;
        b=JIX2iQ9rBcqaC/BQ55pyEyEmAZso+T2ZbWIbSk7OJZeECF6g3msfUWiHdLMvQwstcu
         nPtygSaQGtAYzjX7/tzVzLxLEbK+fI6YKfPNAlnnv5YELePcHBvW9Hcd+n6OwumfjUY4
         WRpUlawhD/UyaiFxATCqkPssB0tSMAyg0RnT9y6c3ZqpOqRIz87LgyJVRvnXn75B9dW2
         Wu/IKIf8EjhDIMNW9zXAV1bSnrs11WSl8Qi+m1XD6FiAwE+JLgPpJaHK2K7lrbqlhXZv
         gk1ziP/nAtu0RukElC89gFHsj/E2R6YPEya1R7dKKtJh1EK3XuglNyGhrnpKYmFrQhoI
         r3Jg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038256; x=1798643056; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vaXwx7GvFVV0KddWd00fJQo8Lf6mFWx66WmXASCcizo=;
        b=jIs44H6bR1rOE3lSXFWDvBicG99vrPcGRBXfDDhAq0fKWvzE+pD9F9tEFZE9yFLyJb
         1402KdVp2duQtKip0exEQ48OWVwUfp5JvUUZ/sfcSU+TKwN+sdiMKcvN50HBGNYYzw4I
         6PmCnlgqjs3aQQEGky74PkM3iWw0Iua3fgQ3nO1kaP8QZ0eh3KL/j5T1HJscvJVeSJf2
         3w/mmEn542ky3+poOfOkydFDYpG+RXAYGZXXq0ke4aWVh6pWj3OGevoqfzotMNNmDAUm
         cngO6F/2WTKgJwQb8jijlY5Xat8eo59kK4EW7RN1jfZdjS6/XxkSjRy3WXtv9oCsdEmH
         im6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038256; x=1798643056;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vaXwx7GvFVV0KddWd00fJQo8Lf6mFWx66WmXASCcizo=;
        b=GBtf7s48eEexkDvzRgJRVYUFIsNEeIiHrdPh+ukPaIZFsh8uwe3L9sFkYFlkFfL4Cn
         ybOx0eB/C4aH+DVJCxOI8OeB/qwwXF7yxqxcyc2wy9YF+Ascm0nOMuCbDHTOtuSFoSEl
         Lp+cHDqhIeP1beLlvF4D9FCtVxFkB3AVvVjZpQI2eQvusOYBah9cp/KKocVW0va8r7gx
         bVEokA6LJCzXJtZt/QgnOKhEBbPvaH8EsCRZGtGkUayAM+aMmM0C5iY/uaGkOH3aztV3
         izEb9Ys39aWHplVHp4FRh/MjIntm/+5Lp6NpaKSALANwh6HztFtVVjy2xX6jGEtvkOV7
         nOgA==
X-Forwarded-Encrypted: i=1; AL+hErFdIq/my4Uu/gQ3mZOH27iOErh1ywTihLjk8YZ/mZmz9WU5bgV3mMlWRkv9lbAQzi16jPeHyZe3OLLHOk+1YYnm@lists.infradead.org
X-Gm-Message-State: AB4q+uHNwZ7WkeNBIfbTjJwcLw9wKWDqtpRec+5hL+3Rj+KkF/ePtJB+
	DXlBcgwaiM7zAzpR7IUPBIsiKCNmvAtRN18Tw41jSe78J4lg2N+PbUA599fsnvQ3n4OgfG77X53
	IgkBkOkFUpr7F2ubOA4kaQ03DsaaBMJc=
X-Gm-Gg: AZFdTZeM0YziOrigvkjHICx5fKWTP8QWYloDL9oGkmz1OfpA+jckRU4qbaBxiGS2M18
	EVJ00EAbU8ybGYFTZaPUziT8TwNwjj6TBSRHwWvKsVshtAKbbJgOGjiUBzXQ6Il6uN26tjM00gD
	Fvsl/NTc7cM5rTwQUrdw8bNbaaPFsnb0ifPKa8gKwfbGH9T5EFOdGhLGFZ0hEfzm9s8mjqmw7Ad
	vwbv0WLSWJNROs76KmV4kzOkjQonATuNO5780FNj60GQLIF78bNGjHy7c2NmiIex4jFTmIyV+Az
	EtKtH3U44xV2dJMpBGYwc+SE+EhFoCMoTMj+WVQKPtjc6iIoJpYY4Tp49dOwMX8rDt5S+X8/dNK
	bS3o+q6UNAjkE5ibitFFKWTh7OLXWDNUucMWCnrIlWkmcMdz9tM4RD2a4rkU=
X-Received: by 2002:a05:690c:a20c:10b0:8b9:fe5:4419 with SMTP id
 00721157ae682-8b9192dba31mr12283157b3.51.1798038256201; Wed, 23 Dec 2026
 07:04:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218164128.4065204-1-l1za0.sec@gmail.com> <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
In-Reply-To: <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 23:03:59 +0800
X-Gm-Features: Aa3M54o_T63rQDlkAt76Ta7henJ4HGih8Y5DvQS5PZNoP028KVnNdcME0nmIo6c
Message-ID: <CAAwbnpcZURbp=AdN+tikj7V=2yXjW47yRBjCFES6kMURCjTemw@mail.gmail.com>
Subject: Re: [PATCH] interconnect: exynos: register QoS request before adding node
To: s.nawrocki@samsung.com, a.swigon@samsung.com, djakov@kernel.org, 
	krzk@kernel.org, peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com, johan+linaro@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_070418_706020_0CF49987 
X-CRM114-Status: GOOD (  31.99  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 3:23=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:41=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
> >
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > icc_node_add() can invoke the provider's set callback to synchronize th=
e
> > initial bandwidth. The Exynos callback updates priv->qos_req, but the
> > request is currently registered only after the node is added. This make=
s
> > the update fail and triggers a warning about an inactive PM QoS request
> > when the provider is probed.
> >
> > Register the request before adding the node. If registration fails,
> > destroy the newly created node directly, since it has not yet been adde=
d
> > to the provider. Keep the existing cleanup for failures after node
> > registration.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM Q=
oS error path")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > ---
> >  drivers/interconnect/samsung/exynos.c | 9 ++++++---
> >  1 file changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconne=
ct/samsung/exynos.c
> > index 00c81b7..107f5a9 100644
> > --- a/drivers/interconnect/samsung/exynos.c
> > +++ b/drivers/interconnect/samsung/exynos.c
> > @@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform=
_device *pdev)
> >                 priv->bus_clk_ratio =3D EXYNOS_ICC_DEFAULT_BUS_CLK_RATI=
O;
> >
> >         icc_node->data =3D priv;
> > -       icc_node_add(icc_node, provider);
> >
> >         /*
> >          * Register a PM QoS request for the parent (devfreq) device.
> > @@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform=
_device *pdev)
> >         ret =3D dev_pm_qos_add_request(bus_dev, &priv->qos_req,
> >                                      DEV_PM_QOS_MIN_FREQUENCY, 0);
> >         if (ret < 0)
> > -               goto err_node_del;
> > +               goto err_node_destroy;
> > +
> > +       icc_node_add(icc_node, provider);
> >
> >         icc_parent_node =3D exynos_icc_get_parent(bus_dev->of_node);
> >         if (IS_ERR(icc_parent_node)) {
> > @@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platfor=
m_device *pdev)
> >
> >  err_pmqos_del:
> >         dev_pm_qos_remove_request(&priv->qos_req);
> > -err_node_del:
> >         icc_nodes_remove(provider);
> > +       return ret;
> >
> > +err_node_destroy:
> > +       icc_node_destroy(pdev->id);
> >         return ret;
> >  }
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0
>
> Please hold off on applying this patch for now. I need to properly reprod=
uce
> and verify the issue before resending it.
>
> Sorry for the inconvenience.

We have validated this patch with a runtime reproducer and
confirmed that it fixes the initial PM QoS update failure when the
Exynos interconnect node is registered. The test results are provided below=
.

Testing:

Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64
guest (q35, 512 MiB RAM, one vCPU) with the required Exynos
interconnect, device-tree, PM QoS, module and function tracing
options enabled. No sanitizer build was used.

Since the guest has no Exynos hardware, a small fixture module
reproduces the relevant platform-device relationship by registering
an exynos-generic-icc child under a parent carrying a minimal
device-tree node (bus-dmc). The Exynos driver and interconnect
core remain unmodified.

The test enables function tracing for exynos_generic_icc_set and
loads the fixture module. Before the patch, all five fresh QEMU
boots triggered the warning __dev_pm_qos_update_request() called
for unknown object, with the stack showing dev_pm_qos_update_request()
being called from exynos_generic_icc_set() during icc_node_add().
The driver also reported failed to update PM QoS of bus-dmc (src).

With the patch applied, ten fresh QEMU boots using the same frozen
initramfs produced no warnings or PM QoS update errors. Function
tracing confirmed that exynos_generic_icc_set() was still called
from icc_node_add(), and the bus-dmc node appeared in
interconnect_summary.

The full reproducer (including the build/run helper scripts):
=3D=3D=3D=3D=3D init.c =3D=3D=3D=3D=3D

/*
 * Static init process for a disposable QEMU guest.
 *
 * It arms function tracing for the Exynos interconnect callbacks, loads th=
e
 * platform-device fixture module, and reports what the kernel did.  The
 * definitive symptom is the kernel warning emitted by the device PM QoS co=
re;
 * the function trace and interconnect debugfs summary show whether the pro=
be
 * path was reached when no warning appears.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/klog.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <unistd.h>

#ifndef SYS_finit_module
#define SYS_finit_module 313
#endif

static void say(const char *format, ...)
{
char buffer[4096];
va_list args;
int length;

va_start(args, format);
length =3D vsnprintf(buffer, sizeof(buffer), format, args);
va_end(args);
if (length <=3D 0)
return;
if ((size_t)length >=3D sizeof(buffer))
length =3D (int)sizeof(buffer) - 1;
(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static void mount_filesystem(const char *source, const char *target,
    const char *type)
{
int result;

(void)mkdir(target, 0755);
errno =3D 0;
result =3D mount(source, target, type, 0, NULL);
say("MOUNT type=3D%s target=3D%s rc=3D%d errno=3D%d\n", type, target,
   result, result < 0 ? errno : 0);
}

static int write_text(const char *path, const char *text)
{
int fd;
ssize_t length =3D (ssize_t)strlen(text);

fd =3D open(path, O_WRONLY | O_CLOEXEC);
if (fd < 0) {
say("WRITE_OPEN_FAILED path=3D%s errno=3D%d\n", path, errno);
return -1;
}
errno =3D 0;
if (write(fd, text, (size_t)length) !=3D length) {
say("WRITE_FAILED path=3D%s errno=3D%d\n", path, errno);
close(fd);
return -1;
}
close(fd);
say("WRITE_OK path=3D%s\n", path);
return 0;
}

static char *read_file(const char *path, size_t limit, size_t *length_out)
{
size_t capacity =3D 4096, used =3D 0;
char *buffer =3D malloc(capacity + 1);
int fd;

if (!buffer)
return NULL;
fd =3D open(path, O_RDONLY | O_CLOEXEC);
if (fd < 0) {
say("READ_OPEN_FAILED path=3D%s errno=3D%d\n", path, errno);
free(buffer);
return NULL;
}
for (;;) {
ssize_t got;

if (used =3D=3D capacity) {
char *grown;

if (capacity >=3D limit)
break;
if (capacity * 2 > limit)
capacity =3D limit;
else
capacity *=3D 2;
grown =3D realloc(buffer, capacity + 1);
if (!grown) {
free(buffer);
close(fd);
return NULL;
}
buffer =3D grown;
}
got =3D read(fd, buffer + used, capacity - used);
if (got < 0) {
if (errno =3D=3D EINTR)
continue;
say("READ_FAILED path=3D%s errno=3D%d\n", path, errno);
break;
}
if (got =3D=3D 0)
break;
used +=3D (size_t)got;
}
close(fd);
buffer[used] =3D '\0';
if (length_out)
*length_out =3D used;
return buffer;
}

static int count_substring(const char *haystack, const char *needle)
{
int count =3D 0;
size_t needle_length =3D strlen(needle);

if (!needle_length)
return 0;
while ((haystack =3D strstr(haystack, needle)) !=3D NULL) {
count++;
haystack +=3D needle_length;
}
return count;
}

int main(void)
{
char *trace_buffer =3D NULL, *summary =3D NULL, *klog =3D NULL;
size_t trace_length =3D 0, summary_length =3D 0;
int module_fd, module_rc;
int trace_dir_ok;
const char *trace_dir =3D "/trace";
int trace_used =3D 0;

say("ICC_TEST_BEGIN\n");
mount_filesystem("proc", "/proc", "proc");
mount_filesystem("sysfs", "/sys", "sysfs");
mount_filesystem("debugfs", "/debug", "debugfs");
mount_filesystem("tracefs", "/trace", "tracefs");

if (access("/trace/current_tracer", F_OK) !=3D 0)
trace_dir =3D "/debug/tracing";
trace_dir_ok =3D access("/trace/current_tracer", F_OK) =3D=3D 0 ||
      access("/debug/tracing/current_tracer", F_OK) =3D=3D 0;
say("TRACE_DIR=3D%s usable=3D%d\n", trace_dir, trace_dir_ok);

if (trace_dir_ok) {
char path[256];

snprintf(path, sizeof(path), "%s/tracing_on", trace_dir);
write_text(path, "0\n");
snprintf(path, sizeof(path), "%s/current_tracer", trace_dir);
write_text(path, "nop\n");

/* Show whether the compiler kept the callback name. */
snprintf(path, sizeof(path), "%s/available_filter_functions",
trace_dir);
trace_buffer =3D read_file(path, 8U * 1024U * 1024U, &trace_length);
if (trace_buffer) {
say("AVAILABLE_FILTER_FUNCTIONS_BYTES=3D%zu\n",
   trace_length);
say("AVAILABLE_HAS_SET=3D%d\n",
   strstr(trace_buffer,
  "exynos_generic_icc_set") !=3D NULL);
free(trace_buffer);
trace_buffer =3D NULL;
}

snprintf(path, sizeof(path), "%s/set_ftrace_filter", trace_dir);
write_text(path, "exynos_generic_icc_set\n");
snprintf(path, sizeof(path), "%s/current_tracer", trace_dir);
write_text(path, "function\n");
snprintf(path, sizeof(path), "%s/tracing_on", trace_dir);
write_text(path, "1\n");
trace_used =3D 1;
}

errno =3D 0;
module_fd =3D open("/harness.ko", O_RDONLY | O_CLOEXEC);
if (module_fd < 0) {
say("MODULE_OPEN_FAILED errno=3D%d\n", errno);
} else {
errno =3D 0;
module_rc =3D (int)syscall(SYS_finit_module, module_fd, "", 0);
say("MODULE_LOAD rc=3D%d errno=3D%d\n", module_rc,
   module_rc < 0 ? errno : 0);
close(module_fd);
}

if (trace_used) {
char path[256];

snprintf(path, sizeof(path), "%s/tracing_on", trace_dir);
write_text(path, "0\n");
snprintf(path, sizeof(path), "%s/trace", trace_dir);
trace_buffer =3D read_file(path, 4U * 1024U * 1024U,
&trace_length);
if (trace_buffer) {
say("TRACE_BYTES=3D%zu\n", trace_length);
say("TRACE_SET_CALLS=3D%d\n",
   count_substring(trace_buffer,
   "exynos_generic_icc_set"));
say("TRACE_SET_FROM_ICC_NODE_ADD=3D%d\n",
   count_substring(trace_buffer,
   "exynos_generic_icc_set <-icc_node_add"));
say("TRACE_SET_FROM_ICC_SYNC_STATE=3D%d\n",
   count_substring(trace_buffer,
   "exynos_generic_icc_set <-icc_sync_state"));
say("TRACE_DUMP_BEGIN\n%s\nTRACE_DUMP_END\n",
   trace_buffer);
free(trace_buffer);
trace_buffer =3D NULL;
}
}

summary =3D read_file("/debug/interconnect/interconnect_summary",
   1024U * 1024U, &summary_length);
if (summary) {
say("ICC_SUMMARY_BYTES=3D%zu\n", summary_length);
say("ICC_SUMMARY_HAS_BUS=3D%d\n",
   strstr(summary, "bus-dmc") !=3D NULL ||
   strstr(summary, "bus_dmc") !=3D NULL);
say("ICC_SUMMARY_BEGIN\n%s\nICC_SUMMARY_END\n", summary);
free(summary);
summary =3D NULL;
}

klog =3D malloc(2U * 1024U * 1024U + 1U);
if (klog) {
int klog_bytes =3D klogctl(3 /* SYSLOG_ACTION_READ_ALL */, klog,
2 * 1024 * 1024);

if (klog_bytes < 0) {
say("KLOG_READ_FAILED errno=3D%d\n", errno);
} else {
char *warning;

klog[klog_bytes] =3D '\0';
warning =3D strstr(klog, "WARNING:");
say("KLOG_BYTES=3D%d\n", klog_bytes);
say("KLOG_WARNING_COUNT=3D%d\n",
   count_substring(klog, "WARNING:"));
say("KLOG_UNKNOWN_OBJECT=3D%d\n",
   count_substring(klog,
   "called for unknown object"));
say("KLOG_HAS_PM_QOS_FRAME=3D%d\n",
   count_substring(klog,
   "__dev_pm_qos_update_request"));
say("KLOG_HAS_SET_FRAME=3D%d\n",
   count_substring(klog, "exynos_generic_icc_set"));
if (warning) {
size_t left =3D (size_t)(klog + klog_bytes -
      warning);

if (left > 6000)
left =3D 6000;
say("KLOG_WARN_BEGIN\n%.*s\nKLOG_WARN_END\n",
   (int)left, warning);
}
}
free(klog);
}

say("ICC_TEST_END\n");
fflush(stdout);
sync();
(void)reboot(RB_POWER_OFF);
for (;;)
pause();
return 0;
}

=3D=3D=3D=3D=3D icc_probe_harness.c =3D=3D=3D=3D=3D

/*
 * Test fixture for the Exynos generic interconnect probe.
 *
 * The driver is normally instantiated by the Exynos bus devfreq driver on
 * Samsung SoC device trees.  This module provides the same platform-device
 * relation on a generic QEMU guest: a parent device carrying the bus
 * device-tree node and a child platform device named "exynos-generic-icc".
 * The target driver and the interconnect core run unmodified.
 */
#include <linux/err.h>
#include <linux/init.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/of.h>
#include <linux/of_fdt.h>
#include <linux/platform_device.h>

#include "harness_dtb.h"

static struct platform_device *fixture_parent;
static struct platform_device *fixture_child;

static int __init fixture_init(void)
{
struct device_node *root =3D NULL;
struct device_node *node;
struct platform_device *parent;
int ret;

if (!of_fdt_unflatten_tree((const unsigned long *)harness_dtb, NULL,
  &root) || !root) {
pr_err("ICC_HARNESS: failed to unflatten device tree\n");
return -ENODEV;
}

node =3D of_get_child_by_name(root, "bus-dmc");
if (!node) {
pr_err("ICC_HARNESS: bus-dmc node not found\n");
return -ENODEV;
}

parent =3D platform_device_alloc("exynos-bus-fixture",
      PLATFORM_DEVID_NONE);
if (!parent) {
of_node_put(node);
return -ENOMEM;
}

ret =3D platform_device_add(parent);
if (ret) {
platform_device_put(parent);
of_node_put(node);
return ret;
}
fixture_parent =3D parent;

/*
* The node comes from an unflattened test blob and has no sysfs kobject.
* Attach it after device_add() so the device core does not try to create
* an of_node symlink for it; the target driver reads it during probe.
*/
parent->dev.of_node =3D node;

fixture_child =3D platform_device_register_data(&parent->dev,
     "exynos-generic-icc",
     PLATFORM_DEVID_AUTO,
     NULL, 0);
if (IS_ERR(fixture_child)) {
ret =3D PTR_ERR(fixture_child);
fixture_child =3D NULL;
platform_device_unregister(fixture_parent);
fixture_parent =3D NULL;
return ret;
}

pr_info("ICC_HARNESS: exynos interconnect platform device registered\n");
return 0;
}

static void __exit fixture_exit(void)
{
if (fixture_child)
platform_device_unregister(fixture_child);
if (fixture_parent)
platform_device_unregister(fixture_parent);
}

module_init(fixture_init);
module_exit(fixture_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Platform-device fixture for Exynos interconnect
probe testing");

=3D=3D=3D=3D=3D icc_probe_harness.dts =3D=3D=3D=3D=3D

/dts-v1/;

/ {
#address-cells =3D <1>;
#size-cells =3D <1>;

bus-dmc {
#interconnect-cells =3D <0>;
samsung,data-clock-ratio =3D <4>;
};
};

=3D=3D=3D=3D=3D Kbuild =3D=3D=3D=3D=3D

obj-m +=3D icc_probe_harness.o
ccflags-y +=3D -I$(src)

=3D=3D=3D=3D=3D build.sh =3D=3D=3D=3D=3D

#!/usr/bin/env bash
# Build the static init, the Exynos interconnect probe fixture module and t=
he
# initramfs.  KERNEL_BUILD must point at a prepared build directory whose
# .config provides COMPILE_TEST, OF, PM, INTERCONNECT_EXYNOS, MODULES, BUG =
and
# the function tracer.
set -euo pipefail

here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=3D${KERNEL_BUILD:?set KERNEL_BUILD to the kernel build directory}
cc=3D${CC:-gcc}
out=3D"$here/artifacts"
stage=3D"$out/module-src"

mkdir -p "$out"
rm -rf "$stage"
mkdir -p "$stage"

"$cc" -static -O2 -Wall -Wextra -Werror -o "$out/init" "$here/init.c"
file "$out/init"
sha256sum "$out/init"

dtc=3D$(command -v dtc || true)
if [ -z "$dtc" ]; then
dtc=3D"$kernel/scripts/dtc/dtc"
fi
test -x "$dtc" || { echo "dtc not found; install device-tree-compiler"
>&2; exit 1; }
"$dtc" -I dts -O dtb -o "$out/icc_probe_harness.dtb" \
"$here/icc_probe_harness.dts"
sha256sum "$out/icc_probe_harness.dtb"

cp "$here/icc_probe_harness.c" "$here/Kbuild" "$stage/"
python3 - "$out/icc_probe_harness.dtb" > "$stage/harness_dtb.h" <<'PY'
import sys

data =3D open(sys.argv[1], "rb").read()
print("static const unsigned char harness_dtb[] __aligned(8) =3D {")
for offset in range(0, len(data), 12):
    print("\t" + ", ".join("0x%02x" % byte for byte in
data[offset:offset + 12]) + ",")
print("};")
print("static const unsigned int harness_dtb_len __maybe_unused =3D %d;"
% len(data))
PY
make -C "$kernel" M=3D"$stage" modules
cp "$stage/icc_probe_harness.ko" "$out/harness.ko"
sha256sum "$out/harness.ko"

root=3D"$out/initramfs-root"
rm -rf "$root"
mkdir -p "$root"
cp "$out/init" "$root/init"
cp "$out/harness.ko" "$root/harness.ko"
chmod 0755 "$root/init"
chmod 0644 "$root/harness.ko"
touch -d @0 "$root" "$root/init" "$root/harness.ko"

(
cd "$root"
find . -print0 | LC_ALL=3DC sort -z | cpio --null -o --format=3Dnewc --owne=
r=3D0:0
) | gzip -n -9 > "$out/initramfs.cpio.gz"
sha256sum "$out/initramfs.cpio.gz"
gzip -t "$out/initramfs.cpio.gz"
rm -rf "$root"

=3D=3D=3D=3D=3D run-qemu.sh =3D=3D=3D=3D=3D

#!/usr/bin/env bash
# Run one already-built kernel in a fresh networkless QEMU software guest.
set -uo pipefail

here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=3D${1:?missing bzImage}
log=3D${2:?missing output log}
extra=3D${3:-}
limit=3D${QEMU_TIMEOUT_SECONDS:-50}

mkdir -p "$(dirname -- "$log")"
test -r "$kernel"
test -r "$here/artifacts/initramfs.cpio.gz"

set +e
timeout --foreground --signal=3DTERM --kill-after=3D2s "${limit}s" \
qemu-system-x86_64 \
-machine q35 -accel tcg -cpu max -m 512M -smp 1 \
-kernel "$kernel" -initrd "$here/artifacts/initramfs.cpio.gz" \
-append "console=3DttyS0 rdinit=3D/init panic=3D1 loglevel=3D6 $extra" \
-display none -serial stdio -monitor none -no-reboot \
-nic none \
</dev/null >"$log" 2>&1
rc=3D$?
set -e

printf 'QEMU_EXIT=3D%s\n' "$rc" | tee -a "$log"
exit "$rc"

Best regards,
Haocheng, Yihe

