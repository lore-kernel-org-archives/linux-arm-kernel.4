Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A04606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4z05E19m;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=R2SUvtno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=; b=4z05E19m25eeTYmfNtJbF7+D4d
	bWSRk3vBXK/lZK6eY/cujytsantadWJYLwNl4j8intA9kSLasSE3UW/qMHSh/LtCuGUVnpT6j5NtB
	IoYzsLfRakl1cp+jg6WL8iJtsa6bLQn0Le8xrWxSJLI/ZcD9+EdsawP6B5pMwWHodWpsBI9rA4NOw
	Jm171zVb9ZOYMe3TXOXi+CRJH78RVh/qWCQd/05B2tBhjmnuExbQfxDiArqA4ZYOzSmcEnEjpkzY3
	6bSBPn5vwzIm6WlHWtN7Aq9QuCcVRJmC/IDiusunNyooKxuLXQ8ncI41UfGLVJW/qgmbRm/nx5oXv
	6vJ8C4yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs23-0000000Cqjm-03sB;
	Wed, 02 Dec 2026 21:38:31 +0000
Received: from mail-pg1-x562.google.com ([2607:f8b0:4864:20::562])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs20-0000000Cqhp-0MDh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:38:29 +0000
Received: by mail-pg1-x562.google.com with SMTP id 41be03b00d2f7-cd69954c755so9850949a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:38:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247507; x=1796852307;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=;
        b=QoNQIf/5w/Nu4WXA9I75TYk9gRDfrFQJeEBqeMxUVZ6A1JR0f1G+Y180PU4G+gPao7
         eQMaVV++UUlOktJqt5L8Glsf7mcnWRdxfpVLX5I7Jvw8Qc6o75JH0EuOazL4cnZaxwls
         5Dy6QOeS495mHEfBXpgwAPXyaBnf9qfkse0gvkMQjm0KBmgkWB1QS/G5/o5gE/aHDzCf
         hCjZOQN5rUwo1hT6gRtAAz2MZCYTC8EkPTAGtipACJgCcNnu/X/jWmq67TZhCTnTyXDM
         1YbgLJ3GpiKEcrZTffBrrUP3w8p1D0L1dIy8X3lr7YgAhixy9QTPJltAulu5soVygAlH
         DzXA==
X-Forwarded-Encrypted: i=1; AL+hErGYqY4jfTC/fjBZMPcxZSFObzIu1/aMnEJbqi24qW9Y32/NrpQEjOE57csTtJXlvZ9zZR/UnHql2YMngoz85ZQY@lists.infradead.org
X-Gm-Message-State: APuU4Z9/Eb3L7rZDjyNYWn9WYJjfXBrwJidLPGXT3uZz1c7AjUO4c7Nn
	QIUiKfsd9Od+K2+9YmV2ZvNvOElbqhAY4V2x9lkn8PsPXI6SazozOJe0YjLJUXDJT7HYVI2xg6O
	GLNHcL7C8HDJpSdMWwd+AIKZYMONMqfT7b2fM6EcOrumsndTFjnJ3aJsfvk5LmTie8vAFEvLl+K
	ESk4VeVynLMhZQcGUnZtA5dHmZn9dsnIFfOi/J/vAwWSUsQehQoAxCK9XSRlPVJQw2asxmmLSlm
	U4pmxkpPgijVY98BehPdP1mzhaBQOKFP15Dn6s=
X-Gm-Gg: AZFdTZdji9ZMXy+vfbCHCCNYt/sG6gYeqWOxIkBmSEmkpBnUjXBZ1OqeN0C1PZNVGmd
	WNH6KPMn58H199vjV4S52u4UBqGhzT452Ftom17IS1qWytJZdvQMLrlghBjTJquFenz0UJwTCqg
	ZJoIqpQbBQEUHGmjuVpuCCxOyiQCO4Vio1rImV4NeYNQ5uztuC848iabJT9l9rN3BZ3nTK9fRYT
	OJz4PznqkEwFaQmuIqqUDcS+Bq198CX4KLoRkxPtOWhAd1atKoV2mIYIYdR6Iu+lwhHGHucXfhQ
	L8IfQNh+3gGQ4MsOVxdVH+JdjpzSIoHDRRW5/aKgJhWimwGcfwIOdV+F3f9G7CW+1kVq+A+wMbr
	pit/SfHZAGlwGbVsrBiW5hk5mHzB8nopAqwT9+bf6LoLnxHUxND7wELeGH00q16tIugHAMkKJ8g
	Q/pAjo3mNUqXP3dziYTXKVX7GSbAaLmas5mjmVsZZV974x
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3b41c85306cmr43870391a91.1.1796247506566;
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c76397f7sm416183a91.3.2026.12.02.13.38.26
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so20272899eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796247505; x=1796852305; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wytb47+Ucx84Dri6rmNIzZzVxFMGgOyiAPF+ftgGAWE=;
        b=R2SUvtno7YYujTHxiw7FOEDTmMJ1IKbCRexHjLlRHu4mYagX3MfoAKjKvDpooCtUmF
         HiD5p1Q/RMgxzJ6RMhzqivFdkZQWpVjwJtsXd4xZ0cG1U8Sm2r34TCDv37JTaM3nM4T1
         eqM4FFBuDYEHOsjrOff1iwYveZLy4BssvlU8c=
X-Forwarded-Encrypted: i=1; AL+hErEHXnTdyYj+oE2rXoMmqtXIq7Y8S7H7uYXbdpnfQkdGQxTWiLokeVyoKmSp3PtXEXoTlrZgtIYalbr08KGSGPJs@lists.infradead.org
X-Received: by 2002:a05:701b:21cd:b0:1b2:4871:b1f7 with SMTP id a92af1059eb24-1b5568fbfcbmr35525015c88.39.1796247504594;
        Wed, 02 Dec 2026 13:38:24 -0800 (PST)
X-Received: by 2002:a05:701b:21cd:b0:1b2:4871:b1f7 with SMTP id a92af1059eb24-1b5568fbfcbmr35524965c88.39.1796247503730;
        Wed, 02 Dec 2026 13:38:23 -0800 (PST)
Received: from vmware ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm113416487c88.6.2026.12.02.13.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:38:23 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org
Subject: [PATCH v1 0/2] vmw_balloon: Add arm64 support
Date: Wed,  2 Dec 2026 21:38:19 +0000
Message-ID: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_133828_169885_89E743B6 
X-CRM114-Status: GOOD (  18.32  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VMware's hypervisor lets arm64 guests use the same I/O port based
backdoor interfaces as x86 guests by executing HVC #0x86, which asks
the hypervisor to emulate an x86 I/O port instruction. This series uses
that mechanism to run the VMware balloon driver in arm64 guests, so that
VMware can reclaim memory from them the way it already does for x86.

Patch 1 adds arch/arm64/include/asm/vmware.h with the definitions
needed to build the w7 value that tells the hypervisor which I/O
instruction to emulate. Patch 2 adds the arm64 transport and VMware
detection to the balloon driver.

The interface is as follows. Registers x0-x6 correspond to the x86
AX, BX, CX, DX, SI, DI and BP, and w7 describes the instruction to
emulate: bits [1:0] hold the access size, bit 2 selects IN rather than
OUT, and bit 3 says the port number is in DX rather than an immediate.
The balloon uses a 32-bit IN with the port in DX.

Notes on the design:

 - Only the single hypervisor call is architecture specific. The x86
   "inl" sequence moves into __vmballoon_call() and an arm64 variant is
   added next to it. The x86 behavior is unchanged.

 - The vmware_hypercall*() helpers in arch/x86/include/asm/vmware.h do
   not fit the balloon, which uses its own magic and port and needs
   full-width outputs, so the driver keeps a local call.

 - arm64 has no equivalent of x86_hyper_type, so the driver returns
   -ENODEV unless the SMCCC conduit is HVC and the DMI system vendor is
   "VMware, Inc.", which VMware's arm64 firmware reports in SMBIOS.

 - The hypervisor assumes 4 KiB pages, so on arm64 the driver depends
   on ARM64_4K_PAGES. Big-endian is excluded as well.

Testing:

 - Built with W=1 and KCFLAGS=-Werror on v7.4-rc4 with GCC 15.2.0:
   arm64 defconfig with VMWARE_BALLOON=m, and x86_64 defconfig with
   HYPERVISOR_GUEST and VMWARE_BALLOON=m.

 - Ran the driver in an arm64 guest with 4 KiB pages on ESX 9.1. The
   guest has 8 GiB of memory, about 6 GiB of it clean page cache. With
   a 5 GiB memory limit set on the VM, the balloon inflated to its
   target of 777216 pages (about 3 GiB), reclaiming the page cache.
   After the limit was removed it deflated back to 0 and free memory
   returned.

 - VMware's internal ESX balloon test group was also run against an
   arm64 guest with this series, and passed.

 - x86 was only build tested.

Origin: this is based on the VMware Photon OS arm64 patches by Cyprien
Laplace and Keerthana K, linked from the individual patches.

AI assistance: parts of this series were prepared with the help of LLM
coding assistants, namely porting the Photon patches to current
mainline, and reviewing the hypervisor call interface and register
usage. I have reviewed all of the code and take responsibility for it.

Jerrin Shaji George (2):
  arm64: Add VMware virtual I/O port definitions
  vmw_balloon: Add arm64 support

 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 26 +++++++++++
 drivers/misc/Kconfig            |  4 +-
 drivers/misc/vmw_balloon.c      | 82 +++++++++++++++++++++++++++------
 4 files changed, 98 insertions(+), 15 deletions(-)
 create mode 100644 arch/arm64/include/asm/vmware.h


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.52.0


