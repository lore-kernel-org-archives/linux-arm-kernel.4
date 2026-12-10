Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AAB606A681
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R3PmJn7p;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a62L8yT8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=; b=R3PmJn7pjH43eevxPVJQ8sh2ve
	v1McU+bpSOH62FbT+V4OtctoS+TlW/0oVu8a0tLGe8iZTxy3REuiBA1ktJ1VfkrM5jLoq2rqdYx0L
	pnPlUBSER2JIwrWZDMvDZcGQun49jNCZtIFgMgfHQ3cwrNf09fwey65u3vSNgifSc/Ej/FlwL0uYt
	Z7lG5X5DQ0IifIlAOneNRv7TYGDLcbY/pmKKCvqr552H3sjypqtzYaH3VyKKMmPXXncjHk8kr8Zjo
	JgTru92lSmo0AejchADHlvq+0pl5BUrZZCSLTsWwte+vUiQCNyDkLK1WCd0wTg0tXH8EAWi8wp7Ip
	HmNLGLBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdkp-0000000F8Rf-3GdH;
	Thu, 10 Dec 2026 13:00:12 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdkm-0000000F8Qa-3rit
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:00:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907608;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
	b=a62L8yT80NSohTpWPnkNjgshjIF5+ohVmue3yLhxNZwMQXqh9R26EUakY31M6YNdiK2iq5
	Zcs7i50qxW02i9uMNDPJadc0iH8aBOJZvvyHM6Xbp5Pk4G30A6TgIWz+xjxuPc1CAoDPPr
	++lJizWzr046qywkNNU765PtQIQXY8U=
X-MC-Rep: binary re single
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-463-pH1vWcSzMkK74RtylJ7W1g-1; Thu, 10 Dec 2026 13:00:06 +0000
X-MC-Unique: pH1vWcSzMkK74RtylJ7W1g-1
X-Mimecast-MFC-AGG-ID: pH1vWcSzMkK74RtylJ7W1g_1796907605
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso21185045ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:00:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907605; x=1797512405;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IZNH4UyTgxAerYCcPqyhD6UHEPd4kE/w9fl9XjIf9bA=;
        b=G5aa0aulL0Zv0qnwjBtspOEObNuiCBWNVcpfC135U/8CFAXrQvLPLvwUijRRGQ2bqe
         iX1FjGU0ktBnSocTz6AOXscbaguD2v3iZWKm+yvYAZ/neH2Q82l/GJEtxc12Px08ARGZ
         JQIb6lDQmQHZjeDtTWlQlHIxNmotMmaWsPwk8GnWIXr06mtIrPy0Lw3m0sRJbvL0ALd1
         xGszXbwS+ZTLW96FY7QNeoV6pP6h3b9OU8ICH8VW3NAidWHBywbhDhQJkmCl6TTSEoEj
         muL3Vbr1Sa1auRbv3io58M+2Xuw0nRgi8HMKBQSathzlSX3iO5rye5j57SzwYUwUWWHG
         IdcQ==
X-Gm-Message-State: AB4q+uHm9SEZHBUD0JOtTlJ7l7OqDtZUQkj/7+NWrdo0w9xXMu1eREZy
	cPVc2mnhpR5Lo2/Pk5WOHzxl5rylk05Hn4g8/nd/z0v0OfarMsuFUBmxbxtpvkm0W6fwWBxoXEZ
	JqflGPTJ+icaHDBy7GV8jkzBFUJE8TuPBxfZqXlBcrvCjJLsOnYGFSfd26ru2q2or2OQpwFVaNV
	26
X-Gm-Gg: AZFdTZcZAR8XuqNzwTxYlNJLPlSfz/3aLInWeFtIIJODLnTix0feKW110e6na6DemTu
	yDwHMygl+lRrYpROD29RWAa236QB3Se1qZ4xFWMZNoEF2qRdL9DS3pf9nm5Nzql0pOWV1flhMW5
	ZtXx5Nast66bnY184ruTczj+quBKBWuBgl0Wqgid+xQlzrrU9zWZEU9nfZwQzC/+uvP+7R8tx6T
	aGkKfHs5HQ5UGFy5ln5demzqjlVAw4MepBWJwMrjtpzY27JJSBLQU8H1mKiuN4imIU4NrYKYJ5K
	exHKJ7dpIW16biyhpXz7diBmjpxiJUNhlWqUu/qEr7l4kY3dc4ZQa7/BjXLgOX0IRCptdKuLP+B
	gO/vcle3BebG0ABUDokNCsAYw350UfvJwuQCUdGFqRJgcdhlVH2bxjXvn3LkzlrlTEP0ijPbpvA
	==
X-Received: by 2002:a17:903:1b44:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f42c5363d6mr54401645ad.36.1796907604922;
        Thu, 10 Dec 2026 05:00:04 -0800 (PST)
X-Received: by 2002:a17:903:1b44:b0:2ef:ef0e:df69 with SMTP id d9443c01a7336-2f42c5363d6mr54401335ad.36.1796907604435;
        Thu, 10 Dec 2026 05:00:04 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.04.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:03 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Subject: [PATCH v2 0/3] arm64: kexec_file: load EFI zboot images directly
Date: Thu, 10 Dec 2026 18:29:43 +0530
Message-Id: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ7CIBAFf6XZs5gFLdqe/A/TA9CtYLQYwEZt+
 u9CPXucZN68GSIFRxHaaoZAk4vOjxnEpgJj1Xgh5vrMIFBILrBhH+19YjevegqMcNdQfdQSDUK
 ePAIN7rXmzt2P41NfyaTSKIZ1MfnwXv8mXrw/6YkzZEo0st4fUMuBnwL1VqWt8XfolmX5Ak2lM
 di7AAAA
X-Change-ID: 20261209-zboot-loader-e039e58b60c0
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: b_N08btw1UM1bPPqCO7spURaRjONqhDryxsHd3MhWPQ_1796907605
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050009_039512_84ED9D60 
X-CRM114-Status: GOOD (  16.25  )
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
(CONFIG_KERNEL_ZSTD).

  Patch 1 adds the loader and the CONFIG_KEXEC_ZBOOT option (gzip only).
  Patch 2 registers it in the arm64 kexec_file loader list.
  Patch 3 adds zstd support.

Testing (QEMU, aarch64):
  - gzip zboot with signature enforcement (lockdown on): the signed image
    loads, unsigned and tampered images are rejected, and a crash kernel
    stages (kexec_crash_loaded=1).
  - zstd zboot: the image loads and a crash kernel stages; the signature
    path is shared with gzip and unchanged

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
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
 arch/arm64/kernel/kexec_zboot.c        | 351 +++++++++++++++++++++++++++++++++
 arch/arm64/kernel/machine_kexec_file.c |   3 +
 kernel/Kconfig.kexec                   |  20 ++
 6 files changed, 379 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-zboot-loader-e039e58b60c0

Best regards,
--  
Mukesh Pilaniya <mpilaniy@redhat.com>


