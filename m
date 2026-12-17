Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390C6606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cT/X4cg+;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NwYOaOhS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=; b=cT/X4cg+Ebym7hv8LdVWJ95C/s
	PLDYMUpcKxcLAihJPMiKH22AHBS2MA3MUpci3j12j1PJlr79XO8PK2BMW20I/0L1IobjDhtpTBQVk
	q1OmpRvo9cVJKe5MJQpJOE36JGyDa2VcV+tQpqk1O2wYEw/N3H90x/3ujjKQwdL2uVRevFK7hYfar
	eTLcp7JwErGRzFyyIqYT8EOs3wDx4h/JIYeUBw4Ja91lS3H16EaalfBSnI7/NlkFs84UTqOpU9dBD
	FL56q2bpfhpM5TtIlxafsHX8e0NgOrbJbObckW1M2/p+Ozl6BHF3eK5jdzDLTOx9HXL/urQMbHnAr
	qP9+ofYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1O-0000000Gnls-3RQU;
	Thu, 17 Dec 2026 12:55:46 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1K-0000000Gnkr-2pl1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:55:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
	b=NwYOaOhSEY9XzZDVCgDmGcgAgwU0ePp8WDSxGIysjHZxIJu38dho2Z4V1X++te88/U82t8
	NOSwhP1e3jQn/ktJCmFt/DOROZvn2wH9r8Z9GuzLo0a7u6f2F9hL0KsmLBJBYZIdqM0URB
	yCwyCcjxf3hYWiE2ExA/v+oOWuyRru8=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-516-DDfpDMjnNhi3RHfWpOpr_Q-1; Thu, 17 Dec 2026 12:55:39 +0000
X-MC-Unique: DDfpDMjnNhi3RHfWpOpr_Q-1
X-Mimecast-MFC-AGG-ID: DDfpDMjnNhi3RHfWpOpr_Q_1797512138
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so823978b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:55:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512138; x=1798116938;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hKAO+9Yfy6BLMBFooFH3+o3AwrhZ+Xtn/jyW8+NG0hs=;
        b=s6nHOq9+QWKNQQpA9moq8XUw9tuUQChKfi9yO42hUkC5Ko4ofb0nO8ZikQi8ay1QFz
         jxqm3kfa98H+JlTpdZNaKcUjI+CONBRsYk2/qiZq0mAzcs1U9IBcDPVDckS1hiWcXlle
         ig51r/Z1aC8mMuAJO0g405msQPjhuElDHNDMc9G+ZOdfMDB1X5HiXUpmc+fkEfV9xlxU
         uAyWeAlhZrzVX0R/a2Pyf0PZ05wV+OtEz/lVZFOALVr8u0l7N3/fsjTzudnMkUikDMSG
         o0E0uzJ+lWcWA/RMi4Fpz9XI3yAWGbEdTH7H9EzFUKy5msaAX6Q7wbyg2gMcV9g/9KFv
         i08A==
X-Gm-Message-State: AB4q+uGAVtWZmfgDhlfoDuyuT+S8pp659fMO5XPaLfFOPn7cwnORvupB
	LTC19PxKOpAFLrChD3bCJITgMxXpPjN9LgryzdmQLlQtv+h1SeW2DIjSVM5az1QW9nPE5hEXqs2
	WcGz1bGSkCUFHfwtYDt5lXnHG0ITNuuK/ygy/2fxRKC7GkKEy+Uagg6xBRuRTWqs0VwwYcFaP1l
	qn
X-Gm-Gg: AZFdTZdqeDr50ZvFgtSwkCR4GOVu4SuVnnHV/Fqp+7v5FYar7JccyL+FTdnTtNNYTtT
	iwNeZZvZvXs99RE8u22m/keay7T+Ko2mAIvY9Og9oBf1pc/2E/rKnFWoSXQFBYMdt1F+cRBqW5C
	7VAWYwCIhXM3n1DcbXA/eeHL5kMG3oj5ApdVyLFizlCjLs25NOkIgoxT7IgZPpf3n9GqlpJv16T
	eLhpYnbLiVv3HxeV+4Ixm1AQEDtc555LuYVqk4TT8abppPxHBxl2dCaPBFcXdby8+GsGHSXrqnK
	cCHehUrIC/RNNID1X/Hie5raUv0wvwvWxvIh5He1eaQL6U7f82Fy0SIeAE2TGQ0i8fHrmH4sPf8
	a9i0DmlpdhFWB1B47c4dYQTTlsVUk7wxpOxTaGv/3jTRYZhGgwMW1JgYVrexnsqWkd9QEyj9EZf
	I=
X-Received: by 2002:a05:6a00:2c89:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f212b9b190mr1380794b3a.60.1797512138242;
        Thu, 17 Dec 2026 04:55:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2c89:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f212b9b190mr1380772b3a.60.1797512137774;
        Thu, 17 Dec 2026 04:55:37 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:37 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v3 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Thu, 17 Dec 2026 18:25:21 +0530
Message-Id: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw7CIBQFf6VhLeZCbbWu/A/jgsfFYrQYQKI2/
 XehbtTE5SRn5owkoLcYyLYaicdkg3VDhnpREdWL4YjU6syEA28Zh44+pXORnp3Q6ClC3WGzkS0
 oIFm5ejT2Puf2hzeHmzyhiqVRFr0N0fnH/JdY2f1JJ0aBCt61zWoNsjVs51H3Ii6Vu5DSTvzDZ
 vBj82wjE2CMEUqz7suepukFh59ZZPkAAAA=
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
X-Mimecast-MFC-PROC-ID: mOAzuyxsD15GPxPfMQwy8aSLzjuogghmMXwF3nI6p7k_1797512138
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045543_315087_AC958994 
X-CRM114-Status: GOOD (  17.05  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 arch/arm64/kernel/kexec_zboot.c        | 359 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  11 +
 6 files changed, 378 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>


