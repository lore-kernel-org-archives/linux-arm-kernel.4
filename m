Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386FD606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 12:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WoGnbLL5;
	dkim=pass (2048-bit key, unprotected) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M6XSYsbH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=; b=WoGnbLL5sZIAEc
	Wm4LnSuUNu9+Y6Nvn72aqhlqflONkQm6IcRZjmj2e4dW2UB08JIkm/RN5A8G1PRpTuijKBjwP1MJo
	PTz8ysEESnWsZHt5ZuciiHQp7G+j436bL9QkInYVqsMH916PWgy2vhd5OxOvZRdosPaQxQktrHKoo
	ptkZR4SiN/bhxzbfcViAxvk3ELVaNLObdk43mCitVMboWKXbJBucVrttnSl2hE369ClakEPKuFSmT
	7xxAo5AGRBUBTsJYFoMDnSI+17zrfr4Cqtt2VbW/+RT8cdhXzw8KM68+JeF9MizkTQ31WAQqbz2Fq
	aUW/k80AMGSSDN/JxUqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdFJ-00000001uQm-1NG4;
	Sun, 29 Nov 2026 11:39:05 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdDo-00000001tac-1ziy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 11:37:33 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5611193f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 03:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952250; x=1796557050; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
        b=M6XSYsbHHf1o6B5yw/qnxX5EOamJT1W5e9FUPEtqTbbCIjdNlBox6WH6r4ga2V11Wc
         CIdDRTgICz6c0yeJwofN2SSFhWY8/M0FuQXjuqtQ79mUC/uOGrlXqPP3+dNu2Oa2bOB2
         03C1dKCWPU7swMMNYGhBJZ6Hl+8OQnWYqi4AKlfMZwKSq+Vi2pzmIoikWqlOjVi7/dl5
         D+h2WOX/TkgClcb5H50FezP/W6lI/N6frNI8jjGVcmZQ4pS1+sqcu06i4s0KTV5/TizC
         uPbayBJ1EKci6QMoHI3jxl/U9w0Yc6AqEIOzxztWTuQI/zf8hGfa9X/UsnuwYC1fCmXQ
         NSpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952250; x=1796557050;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
        b=QLkskrZ+KDJ1JeU83cwimlfWZuYrHh2tApco3xTjyq72AVWPc1nnqqp3441tvr9YnI
         nGR1aV1iCIGfNT3P0YZ4qPKkR/t/H8AXaQP6lv6ijAfz9Uvaxn3JTunJkMKSz+7g4TWV
         /Fyf8K5V4mcoV3w6ulYqFjqWS/Of1mFYHRgAxiimJv9RMgOy3Os6+nPecgzahVavbMAc
         oWhKFPi+9ebq9QYG5cZyctdVfHg5UoP5VDfMff0lE124xw5cONWgb9f9xpJ22RHvG/nS
         DodOQsnXwQcUgFU9+lafCUYJvXKA4prok4XpS3m0MN0O+1yyxCwH4k0SF3bh1J2J90Ql
         bTvQ==
X-Gm-Message-State: APuU4Z/eqsI4Pjx1OEh9MGDFVVnAU218OZu+X3yhI8Y7/0jKtuEzVsWb
	si1YVOuLpGGh8MurjAmJd2qKgoiDY91Ev0PR+7yqb3Ks+DfcbG0Se0b+UkUM+tvXnuM=
X-Gm-Gg: AZFdTZdsBmJ10/1OEJ530x7Cg8yooyQGFD3B9o/rMklWb0i/+CjPgCaWT/v9Ma+kXux
	eW5Xp3X/zd9N9/g4fVxgj7z3jDSyyxFYkmWGA12g7Tu/RKgMryMJ16Nt19Y0IWlDDDZf0iYYtjV
	qFcSjFAcvGYrdmn3Lxi76o7VSqFaZxMNuY8M36/PDsIDagUD2zEjEZ826smSJZH0KANc0BGh+ap
	wTkBA3FcqiZwWWrVk7oVSfHOrQlxpZH3hZxESDKNvIMeDPZUBDwJAX/p1DkFsJh5BMnr7pVY3v1
	tX7TsFmFiOaCYhIma063Wf29txCoIAZTLF+CjTFA8D17WZIZEmjkSOFkJFWuFtQePlk7oHJ+wS4
	79iHBDLqo6WUXaI4cmi1Mcwc7wwt06jCRFBowFMwItp/f7qpnTOPDrPv5FRQlCutlJXedpJvDF6
	errb42PwE8l03Ovr6IUGmTwR3DHhr2j+GVLgFBH1RqkFgyNZhKe/XqiM0DpxfAIX8KqAlCOejd+
	IFhbQNfR6KWz0OowUCj88zyqJt2fruDdp1eMhXEYX7vtqhw1I9GIiNXab+0VXDSae/ZmgLstq3z
	x7dkkR2ngksf7EXDjiwZ02ZJrs3OnxayRzldZbQ8Dq1m9Nuo1u20x/JIjwV0tBUUp4C9Fe3C33U
	+edZMzoNMAw4nHMf/CKDl2mhTYfnFv/R+kc3gpq5qIk1OvYrxeG5GFMnKR5+01KJ4CzfxjCs=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id ffacd0b85a97d-4c0a100dca2mr13519288f8f.43.1795952250386;
        Sun, 29 Nov 2026 03:37:30 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:29 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:45 +0100
Subject: [PATCH v4 12/14] Documentation: accel/thames: Add initial docs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-12-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_033732_567808_A9717CC5 
X-CRM114-Status: GOOD (  22.92  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With pointers to the other components, how users can make use of it, and
how to enlarge the CMA pool when a model's buffers exceed it.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Describe the attach, the capability query's contents and the CMA pool.
- Call the firmware's word the sequence number, as the uAPI's Fence is
  the dma-fence.
---
 Documentation/accel/index.rst        |  1 +
 Documentation/accel/thames/index.rst | 54 ++++++++++++++++++++++++++++++++++++
 MAINTAINERS                          |  1 +
 3 files changed, 56 insertions(+)

diff --git a/Documentation/accel/index.rst b/Documentation/accel/index.rst
index cbc7d4c3876a..eb115413db07 100644
--- a/Documentation/accel/index.rst
+++ b/Documentation/accel/index.rst
@@ -11,3 +11,4 @@ Compute Accelerators
    amdxdna/index
    qaic/index
    rocket/index
+   thames/index
diff --git a/Documentation/accel/thames/index.rst b/Documentation/accel/thames/index.rst
new file mode 100644
index 000000000000..7d3c4727b5bc
--- /dev/null
+++ b/Documentation/accel/thames/index.rst
@@ -0,0 +1,54 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+============================================================
+ accel/thames Driver for the C7x DSPs from Texas Instruments
+============================================================
+
+The accel/thames driver supports the C7x DSP cores of the Texas Instruments
+J722S as compute accelerators, for workloads such as machine learning
+inference.
+
+Each core runs a firmware that remoteproc (Documentation/staging/remoteproc.rst)
+loads; the driver attaches to a core when remoteproc starts it, or at once if it
+is running, and resets a core through it after a fault or a timeout.  The
+firmware's source is at https://gitlab.freedesktop.org/tomeu/thames-firmware/.
+
+The driver and the firmware of a core share a block of memory reserved in the
+device tree.  It holds the core's Ring, the queue of submitted Jobs in the order
+the core runs them, and the sequence number the firmware writes as each Job
+completes.  The driver adds an entry to the Ring and rings a mailbox doorbell;
+the firmware rings one back when the sequence number moves.
+
+Each file that opens the device gets a Context: a page table the core switches
+to while it runs the Context's Jobs, so the buffers of one client are isolated
+from the others'.  A buffer is created without a mapping and bound into the
+Context at a DSP address the client chooses.
+
+A Job is created once from a program, its parameters and the transfers the
+core's DMA unit performs around it, and is checked then.  It can then be
+submitted any number of times, in arrays of Jobs that run in order and signal
+sync objects when they finish; the call waits on no sync object, the fences of
+the listed buffers order the work.  The drm-gpu-scheduler spreads the
+submissions over the cores.  A Job that faults leaves a fault record, which
+userspace reads with a query; the capability query returns the kernel driver's
+own limits and address ranges, and the hardware ID on which userspace keys the
+hardware's sizes and addresses.
+
+The buffers a Job's transfers read or write are created contiguous, from the
+kernel's default CMA pool.  A model's largest buffer can exceed the pool's
+default size (32 MiB in the arm64 defconfig); the driver then logs an error
+with the size asked for, and the pool is enlarged with the ``cma=`` kernel
+parameter or ``CONFIG_CMA_SIZE_MBYTES``
+(Documentation/admin-guide/kernel-parameters.txt).
+
+Everything else is done in userspace, as a Gallium driver (also called thames)
+that is part of the Mesa3D project: https://docs.mesa3d.org/teflon.html
+
+The interface is described in ``include/uapi/drm/thames_accel.h``.
+
+.. kernel-doc:: include/uapi/drm/thames_accel.h
+   :doc: Terms
+
+Hardware currently supported:
+
+* J722S
diff --git a/MAINTAINERS b/MAINTAINERS
index 065723fa307c..9ef30eaf381b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8224,6 +8224,7 @@ M:	Tomeu Vizoso <tomeu@tomeuvizoso.net>
 L:	dri-devel@lists.freedesktop.org
 S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/accel/thames/
 F:	drivers/accel/thames/
 F:	include/uapi/drm/thames_accel.h
 

-- 
2.54.0


