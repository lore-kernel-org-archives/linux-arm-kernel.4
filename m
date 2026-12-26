Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AF5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 10:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HeNmcTTA;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F6CtEGNV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=; b=HeNmcTTA/5yhPnomd+CAVdbwcI
	FaqeDHb+nM+7puSrRd6tvU3ig/VD5HMkO3BKSPn1Tcwlpc5rjrWiTMmMkbeQjAM51MnxTzvU5lFIN
	NTNXpDtF1nXcmYl4uWM0bReMMpzAEuFeJts5deCWu9iJQ0yreznxFFAdzHoEDk5l4dyoqrfIRchDv
	YF63+ZrfdQj4Tz/z361KadKWl0sHxXMXK9A8I+eme3a5V07gM5fxVfOEww0kJ6FSnBA9EUZbn8581
	Ldey5bnu4m5gMkPjefjFGlKOc7slh25/iHjxRaSOjhXJwpDic2XzjvTeQpS2NEagQNpFqHMWakRRU
	W6CSiLKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNi-0000000HL6r-154f;
	Sat, 26 Dec 2026 10:52:10 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNe-0000000HL62-0A49
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 10:52:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=;
	b=F6CtEGNVHQa+7rb73JyT2pnERz8dtftZLRCPsTdWmIQOkTdvbPPM8C+8a9kD9aWh8bSGb0
	StiuhBdUQJvEOSSU0q18J/Gcezg9JMn8wJYEmCyCwwBWj3zC61pW0DFp1WTvD7qhfhQ1II
	6qgWaTKIw5mMcB+1Ltg7EiTWaiUEEN4=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-338-fZNYwylfO5upkdocuUWthA-1; Sat, 26 Dec 2026 10:52:00 +0000
X-MC-Unique: fZNYwylfO5upkdocuUWthA-1
X-Mimecast-MFC-AGG-ID: fZNYwylfO5upkdocuUWthA_1798282319
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so59700585ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 02:52:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282319; x=1798887119;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eoYfnfVj3jHXp0zgM5lUeWo62ybA+2TAT6HdHpansdQ=;
        b=CiR4ddc0n3Ee8UiLDQtYFYdMl+P5k22BNeoaetCm+xbfZ9u4ZxuOeIUlyhHJVPN1BV
         woPQeWfEa16G8Hf0PrjgzCCyNLqki+4e61zkNOwjWZn3kxCl+QAJ8p5M9POXrMfILQMH
         fNP099nvK3fr1FObhGKbKKSzjEI6/2bFqTzB4PbvXr0gIoOO6jPJAAYjSmAYT7hj3CZ+
         hC1smliLNDqy5sIUa+rV3l04Sq2FQ01MiiKtuIwR93nj72ZQJBgWZgJzDn3DKOIeaO7u
         PeiRwyw8J2CU32nQoxXxTFizIj7SXVy9gxkzLSyBPhKp9j0WppZCruxP/4Q6k5GtbkFG
         NNRQ==
X-Gm-Message-State: AB4q+uGffzkNMzOVVRAHHl36po5p9mXT6cPaZ2vymv4170ow6JCanvt7
	Xshxy/xU34I1Zv8IfftrpgqSL71p+CQpnOxJ669r6aErYHP98rHZZ+tseSBbCxR+abNNIn+JHNG
	GgkUuJV7g5Lhcw/7O8oACwasJ1ZagSLU6GO7/cMKtoOdD0FLALh1uBi1zilgNjkv03G4i8k7wGY
	mx
X-Gm-Gg: AZFdTZfSs2d57hrCJckBx6CjXU2kfKIEk8m6ZqSU6fNRijriAVaaafrpsTeHHQBOZm3
	uLiWMT+2uIwETyKdTYHyVh8JB/nqSzj7ejiANKZCzXJKcHrryYX4d+ocsf6XJclNG3v8cTA1QZB
	VlVqxIAEYdmELBaP4jp9PHk9evtnNVx5osG3fzoMUqJ8qAgfG8XX92rPsQHi22hl2rZlGRCj+0u
	cDK8xYlByMrLa7XZBCbfUPjVcc+NjsnyHloMOc2S/+uWQbgpjXjLcjI8zQWndekJyuOQVyfj6ZC
	t2m9pQarnIYX+cZwc1eec4uDBFGwWZNAZJ5msGCTaisDf4geoKuJ/7U8HOuWvDPDYObLkT1iAMN
	NOfANjP7nhejSi3f9sDKnR4OMqWCyBiITDKehmMbEy4K9ia47M17iobbpj1M7WNmbao+HDucbQe
	DVgUy+eOtW
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr135513165ad.35.1798282319350;
        Sat, 26 Dec 2026 02:51:59 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr135512955ad.35.1798282318905;
        Sat, 26 Dec 2026 02:51:58 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:51:57 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v5 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Sat, 26 Dec 2026 16:21:38 +0530
Message-Id: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPyw6CMBAF0F8xXVszffCoK//DuChlKjVqTYvER
 /h3C24Q4vImc+7NvEnE4DCS7epNAnYuOn9NIVuviGn09YjU1SkTDjxnHBR9Vd639Ox1jYEiCIV
 ZWeVggCRyC2jdY6zbH7453qsTmnboGC4aF1sfnuNex4a7P9Udo0A1V3kmC6hyy3YB60a3G+MvZ
 Oju+EQzmGmeNDIN1lptaqYWWkx1MdMiaaFEgbyA9J9eaDnV5UzLpCUYKVhaLjPzo/u+/wDYuUW
 ldQEAAA==
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nFuCChuV9lAwwGQC-AyIF0Y7uOSeyJ9LvOn9Rj3OHg0_1798282319
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_025207_353006_53828B86 
X-CRM114-Status: GOOD (  17.75  )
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

This series adds a kexec_file loader for zboot: verify the PE signature
over the whole file, decompress the payload in the kernel, and load the
resulting Image through the existing arm64 Image loader. Both formats
Makefile.zboot can emit are supported: gzip (default) and zstd
(CONFIG_KERNEL_ZSTD), including images built before 0b2c29fb68f8 that
used the zstd22 name and a trailing size word.

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64), for gzip, zstd and legacy zstd22 zboot:
  - with signature enforcement (lockdown on): the signed image loads,
    unsigned and tampered images are rejected, and a crash kernel stages
    (kexec_crash_loaded=1); with enforcement off all of them load.
  - a malformed zstd payload is rejected before any allocation, even when
    the PE signature over it is valid.
  - the bare Image path still loads, confirming the loader list ordering
    did not regress it.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
Changes in v5:
- Rebase to linux-next next-20261221 (742bc5bf1c12); no functional change
- Pick up Acked-by from Mike Rapoport and Reviewed-by/Tested-by from Chris Down
- Link to v4: https://patch.msgid.link/20261218-zboot-loader-v4-0-40c431cd185c@redhat.com

Changes in v4:
- Patch 1: add a help section for the hidden CONFIG_KEXEC_ZBOOT option (Mike Rapoport)
- Patch 1: pick up Acked-by from Mike Rapoport
- Patch 3: reject zstd payloads with trailing frames, matching the gzip path (Sashiko)
- Link to v3: https://patch.msgid.link/20261217-zboot-loader-v3-0-3937e270e58a@redhat.com

Changes in v3:
- Patch 1: make CONFIG_KEXEC_ZBOOT a hidden bool that defaults to y, since the prompt did not buy much
- Patch 1: reject an Image whose image_size is smaller than the payload or
  whose image_size + text_offset wraps, per Sashiko:
  https://lore.kernel.org/all/sashiko-outbox-261131@kernel.org/
- Patch 3: accept the legacy zstd22 compression type written by kernels before 0b2c29fb68f8
- Link to v2: https://patch.msgid.link/20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com

Changes in v2:
- Patch 1: fix Kconfig placement; fix header (load_size/static_assert/MAGIC/PE checks); harden gzip; add memsz overflow guard
- Patch 3: fix zstd size discovery (FCS + legacy fallback) and help text ( Chris Down suggestion)
- Link to v1: https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com

To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Baoquan He <baoquan.he@linux.dev>
To: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
To: Nick Terrell <terrelln@fb.com>
To: David Sterba <dsterba@suse.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: kexec@lists.infradead.org
Cc: linux-doc@vger.kernel.org

---
Mukesh Pilaniya (3):
      arm64: kexec_file: add EFI zboot image loader
      arm64: kexec_file: register the EFI zboot loader
      arm64: kexec_file: support zstd zboot images

 arch/arm64/Kconfig                     |   1 +
 arch/arm64/include/asm/kexec.h         |   3 +
 arch/arm64/kernel/Makefile             |   1 +
 arch/arm64/kernel/kexec_zboot.c        | 364 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  15 ++
 6 files changed, 387 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>


