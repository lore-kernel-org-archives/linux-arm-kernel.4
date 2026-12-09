Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022A3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UvfttAJG;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDQ3hPYb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=; b=UvfttAJGFpomoZFX+UOJdIM3An
	NYrKYyEKEq41dOwGfbZYIA6116G0f16Mi+L9b4lszoczAvOsjTUszD20p8DZn61ZItfC7KzeiGz+O
	+Az7Jl+d7ByB9GUWk4K58BgC1+Dkw3zFeK95boy4ZltySWNGWVG8SI4lG9ToZ3yk6AvF+wrA+5dWn
	B/FCVaQfoExQd3FdntpJYoKq08tnAfmYubs/2HeccunMB/wJkmyiWr8oKUeABrtv1MLmLahidwdXk
	FvdfVYH9gzWu/2pgqeW93B/kYszwSgDAuD7lE3d9YosP82QuoRKPChEMA0QhSbpOnsZgj5WwRIJ6q
	TTAaEAfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJvp-0000000CV2n-1u0k;
	Wed, 09 Dec 2026 15:50:13 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJvn-0000000CV1y-2RHE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:50:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=;
	b=VDQ3hPYb1u8WOcIYA/7T6Ur70o5IqZ9s3LmMLnmIvPO1Sh8JjMDOwNwgmaPamYe58LHqZm
	3k+FcXlEL2ZRBh+VU52srotAtyq59b0q+ciPqQ3Cbr8lzcpbQvW/fWpFLnHqp+QGmmlJei
	wmhT0J9kaKstL+B2LPGq8ZQBuHYQXCE=
X-MC-Rep: binary re single
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-661-RF4663z9NniuXMhgLlTk7g-1; Wed, 9 Dec 2026 15:50:07 +0000
X-MC-Unique: RF4663z9NniuXMhgLlTk7g-1
X-Mimecast-MFC-AGG-ID: RF4663z9NniuXMhgLlTk7g_1796831406
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so580158a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:50:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831406; x=1797436206;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yxwl5tcTdoWYthNL8rBg9rj3GsyN5uJt4gA2vP3gD9A=;
        b=ASFiTOx0kPxy8wEDrSOh7IOeIOrBkPEyf/1U/Sc7qMu3V0iCwumtNPMOQCYrKwRoSJ
         bn8ZvQrNfr0lxOUNSfJOTqWGGEA9dTelkYoQIaRvaA3DVy4/K2vVC25NhYa8LY/aF7x2
         4APm1VrFTF48J8Q84yq7mv0UW7E25raYOzzwjzA/Op0hGgG9/gRXPzLzlI2f/AUO5Q9F
         PVdLSpfTAtsVHuwH+9rye/47fFszYwW4E1XTXQ9eiD9eVJj56PyjB7fpi75TUIuAjrTP
         czRkejqH8XveNcY7ksGAWoD6IyclKbVtegb/zMuTjRwyHUxZkPKMnhW4Ir66nl6ry8X6
         dx9g==
X-Gm-Message-State: AB4q+uGzxjp8IOaNO8xLorHC/P1GI8CpttO9NOwSeJxCFEfsLm8OQxPS
	Kx1JDsSG2ZSbSBtiad76AFEdu1rf8381Rd+5NlSkbeWh8EJ/5oQvjHV8WdxwyUz4aKWUhlgJIAe
	WxSYSIe+V1nYn98oeecOt9KxTT02b0JCSC60ZOHX9sRFiMx4fXRgM1oMcmtqv8Zj82wAugZuIki
	IO
X-Gm-Gg: AZFdTZdCvEuyqyrSyOp2AwtpJo87W9gb8sf0eVFCLNziPrZeDJMwbVCKVnaPCTKwunt
	HoOoaaKCKzd/iGyximi99bnKtiw786qW5o3/Rv29Ip0zpdOQ4rrwUSOzLeIErM8p4n+kboZtnYH
	ZQectsOSClBp4e3W/Hmsqqrh5pqmljASP5YteC/mJvVhSgV2yVd/FDvgioe5gAWjO4YWZUhyCZ7
	UvZY9lOlZwK2cp0f/acjJsW9++S+BtZskMjUxvCNMD7DxtRP3gJVTmOQM9UGZAWwOYIKGO75H8v
	QEpTSq64PVChy4a/XXw62NW7ou0HBSLpw6JRi/wfgL2EO1qj5o2vlJRDD0DAj9hVb7S6gD+bBha
	UdQJUV5QuCy9UNQDCWXj06KgUPblagdq2+ZgEPZAclEkpsCjcbBl+w+CT4qrdRGQYvfW3Kq1qqA
	==
X-Received: by 2002:a17:903:1986:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f42c58b84amr24669785ad.37.1796831405895;
        Wed, 09 Dec 2026 07:50:05 -0800 (PST)
X-Received: by 2002:a17:903:1986:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f42c58b84amr24669515ad.37.1796831405190;
        Wed, 09 Dec 2026 07:50:05 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:04 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Wed, 09 Dec 2026 21:19:46 +0530
Message-Id: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ5EMBRG4VeRu54mV4UMryKz0PqZK6LSIkK8u
 45ZfotzTgrwgkBVcpLHJkHcFJG+ErLfZuqhpI0mzbpINZfqMM4tanRNC6/AWYn8bQq2TDGZPTr
 Zn139+TusZoBdfg+6rhsAC+62cAAAAA==
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: xbvfOH6uNcudol9pCUhSbGB-6dPgi7Pe2r6z3PfDcUs_1796831406
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_075011_731021_112C3235 
X-CRM114-Status: GOOD (  13.23  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64 with CONFIG_EFI_ZBOOT, the kernel a distribution installs as
/boot/vmlinuz is an EFI zboot image: a PE/COFF wrapper around a compressed
bare Image, with only the outer PE signed for Secure Boot. kexec_file_load()
has no loader for that format -- arm64 only understands the bare Image -- so a
zboot kernel is rejected at probe with -ENOEXEC and cannot be loaded. Under
Secure Boot, where kexec_file_load() is the only interface that verifies the
signature, this leaves kdump with no crash kernel.

This series adds a kexec_file loader for zboot, following the x86 bzImage
model: the whole signed file is handed to the kernel, the outer PE signature
is verified with kexec_kernel_verify_pe_sig(), the payload is decompressed in
the kernel, and the resulting Image goes through the existing arm64 Image
loader. Both formats Makefile.zboot can emit are supported: gzip (default)
and zstd (CONFIG_KERNEL_ZSTD).

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64):
  - gzip zboot with signature enforcement (lockdown on): the signed image
    loads, unsigned and tampered images are rejected, and a crash kernel
    stages (kexec_crash_loaded=1).
  - zstd zboot: the image loads and a crash kernel stages; the signature
    path is shared with gzip and unchanged.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
Mukesh Pilaniya (3):
      arm64: kexec_file: add EFI zboot image loader
      arm64: kexec_file: register the EFI zboot loader
      arm64: kexec_file: support zstd zboot images

 arch/arm64/Kconfig                     |   3 +
 arch/arm64/include/asm/kexec.h         |   3 +
 arch/arm64/kernel/Makefile             |   1 +
 arch/arm64/kernel/kexec_zboot.c        | 300 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  16 ++
 6 files changed, 326 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>


