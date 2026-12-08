Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0890C606A696
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wn2tHtU3;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DU795jYM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=; b=wn2tHtU34NsytabmGXP0fE+pSM
	87bXQJEAQ6kyz8Q4qc8VKXtBzEi9TLjVhEYh4YjeYgktWDYU/1OGbf8hg1DB1roMGoG9lt1I/RVS5
	3h5pkVf930s//a19rU48khEe/uKnaIGjDgoQgxGBidzkM570BABd8ctu+A9Vs3eScWfli1pzcYsBu
	Q7RQDXpkO5rZLWnwQ7ep215TlF/7/ZfKNDA/7A9Hz0vyumNgI/QW52G7nkxO7KBf94FejV9qN1xnd
	J9FYHxKoBTXrh8rI0/zOfU6kgvKyd/FTAcqAjnubAz/II6Yif6nrvouEFz71sZ5aTYVEC6N6MNISc
	IJaOZOdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapBk-00000008MIb-1p4w;
	Tue, 08 Dec 2026 07:00:36 +0000
Received: from mail-ua1-x963.google.com ([2607:f8b0:4864:20::963])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapBf-00000008MHY-41eh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:00:34 +0000
Received: by mail-ua1-x963.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1853138241.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:00:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713229; x=1797318029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=;
        b=hD1BhPqV+zrsAXxD+zI2QaoxZWI4d7q57cL9yxyDxM4Vw02/3IOJxjGHE3KetRsXkN
         F4/xW+T0wnNFmzOkIMhtgRQMS1M+J3o3AM7Fg1sRBIUosOjrOr4jhmpG6M10cVym41Za
         DXJVjeVNNrurCjZT8e+FcMdkqF/D0y4dNLldHqjwKJfB5L+IYOHvGtvFnV79+qltSZu4
         Plfogowua/qv0uNr5qLJpHv+caLaKmEX7ox4Nzv3ohG9BCGqCVRZiAj7AAMxtY8PW/UN
         WvOBVyK5kBCgJ1yMUAhherAuJgMynxdTa9OHfMT7nDpub5AmigIDvinfrCfO9dTuqSV6
         EX3g==
X-Forwarded-Encrypted: i=1; AL+hErEhup2/EIVXxNmosLO8uknjCscqTdXbDfDTrmFc1ZnZ7u2zGyaHDfXUp6NHIa10GKsOzTAr+JvCOLMWrxBRN95s@lists.infradead.org
X-Gm-Message-State: AB4q+uGbQXe89yWpEXuivcMQV/JQFR77DptkgpdRue1Qv18OfHXLCKMi
	TZjxO/nxxoxgAIn1+YzWii5a/UTKxnvKN0wwTtDh9y/QShs6zp9xnL2BljurAuCW4rHleqUtRT3
	xwj09EJrl/6QtA8HKqB2cgoKf4A/MPAmPo8pXsuQKV8cCZyHP3LqtXqyNsn1zn6kXScx31kIBEo
	UzxU4YINMSCLCoApX1Rv5VP+bM7hbFCmuRReCfyu4C0S+PvZfkJ1RLAm3XHwIb8D7WVEb+TlK2b
	Yk1BYPyPoLaQLHTqotR45Kcx8XDues7+uEWC/w=
X-Gm-Gg: AZFdTZfPV8cB0MTxoRcYtU5SRSEcBzSyh0nA04MopvsIJdtAiPxg6sXBLUa1DLBavF7
	IvHehePqKA6+liouYBkvIkcXe0ToFEazmw794hwvjKLqlGuRVZy//Oz5cQnjcrSXreBFmxLzCk+
	60q89j+uPtspJgKCAG/GAQrZa7JXqtOZgsIvpGI1LJrzf9Y+ulHtYh0QzT4QmBtTVDtgqNtuFGs
	UpGSeSchsIIvqe3PxTwnyKk/uzTNtTyxlhKttPleLOPY/i5O49uxQYDmmkqWhQ4ucHdb/5TUJYj
	HMYXzGBu9vkNTjwKb9NqdnERNxemi+O4v9j/UbJDdhxi5/o5c0YDUhsLDxQk+9B1TINVSV3Woz3
	VF7ivClxNigr+GU9ezeuWG6vSjqfVm/mI/ca6ETUR2as0KZm7XDNpuIVAbziMPjcCsFI7xIItCX
	sD3vAgJaad1HwHlFp9TNt/DavRoPyAElfnhwxUWBnu0QEVbAI=
X-Received: by 2002:a05:6102:5241:b0:7cb:bda3:27ab with SMTP id ada2fe7eead31-7daec734d6emr11180214137.13.1796713229314;
        Mon, 07 Dec 2026 23:00:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7db2cfe102esm23460137.9.2026.12.07.23.00.29
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:00:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e1950a0dso82551066d6.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796713229; x=1797318029; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C4DifhWDPj8QHoRN3AweuN8rcbANaizwUqXnEYhDLkI=;
        b=DU795jYMBvp2K5nqnnJCv/MORZy2JbEhkXptFDKU5Xge6Mql/Itd+ipsbFijKUYvwd
         WuT0qU8ainffJAS4cdHCZ58we6lNuFvIA8JYVLDARvHmAF1bBSuPCuYUFzFgWCNEH69G
         1b7S1oYXoqrcXSX0kwHxoa4Hu90C86A6vc77c=
X-Forwarded-Encrypted: i=1; AL+hErHr87/raIjKAA43fV3ihFhUukLN2myuEmWOD1BcPZStI9n6/FlXKedL7cOIhn+QRCCrL7d0/F9fiAXqDYWqnE4g@lists.infradead.org
X-Received: by 2002:a05:6214:29ee:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921e247a622mr171557336d6.38.1796713228484;
        Mon, 07 Dec 2026 23:00:28 -0800 (PST)
X-Received: by 2002:a05:6214:29ee:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921e247a622mr171556886d6.38.1796713227846;
        Mon, 07 Dec 2026 23:00:27 -0800 (PST)
Received: from vmware (c-73-71-201-56.hsd1.ca.comcast.net. [73.71.201.56])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm108428446d6.6.2026.12.07.23.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:00:27 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 0/2] vmw_balloon: Add arm64 support
Date: Tue,  8 Dec 2026 07:00:11 +0000
Message-ID: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_230032_050724_5FCDC9B0 
X-CRM114-Status: GOOD (  20.97  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Patch 1 adds arch/arm64/include/asm/vmware.h with the HVC #0x86
definitions, a vmware_x86_inl() helper that issues the call, and
vmware_hypervisor_detected(). Patch 2 uses them in the balloon driver.

The interface is as follows. Registers x0-x6 correspond to the x86
AX, BX, CX, DX, SI, DI and BP, and w7 describes the instruction to
emulate: bits [1:0] hold the access size, bit 2 selects IN rather than
OUT, and bit 3 says the port number is in DX rather than an immediate.
The balloon uses a 32-bit IN with the port in DX. This is not an SMCCC
call: SMCCC uses HVC #0, and the hypervisor handles the two separately,
so the arm_smccc helpers cannot be used.

Notes on the design:

 - Detection: VMware's arm64 firmware does not describe a balloon
   device in ACPI, but it identifies the hypervisor in the ACPI 6.0
   FADT Hypervisor Vendor Identity field as "VMware", the same way
   arm64 Hyper-V does. vmware_hypervisor_detected() checks that field,
   and the driver returns -ENODEV unless it reports a VMware guest.
   The hypervisor does not implement the SMCCC vendor hypervisor UID
   call, so arm_smccc_hypervisor_has_uuid() cannot be used. If a future
   version adds it, vmware_hypervisor_detected() can check it as well,
   as Hyper-V does.

 - The balloon protocol works in 4 KiB pages (each batch entry is a
   4 KiB-aligned address with status in the low 12 bits), so on arm64
   the driver depends on ARM64_4K_PAGES.

 - On x86 the driver keeps its existing "inl" sequence, moved into
   __vmballoon_call() next to the arm64 variant. The x86 behavior is
   unchanged.

Changes in v2 (addressing Arnd's review of v1):

 - Move detection out of the driver into vmware_hypervisor_detected()
   in asm/vmware.h, which checks the ACPI FADT Hypervisor Vendor
   Identity field. Drop the DMI system vendor and SMCCC conduit checks.
 - Move the HVC #0x86 asm out of the driver into vmware_x86_inl() in
   asm/vmware.h.
 - Drop the !CPU_BIG_ENDIAN dependency, which no longer exists on arm64.
 - Explain the 4 KiB page requirement in the Kconfig help and commit
   message.
 - Retitle patch 1 to match its new contents.

v1: https://lore.kernel.org/all/20261202213821.22333-1-jerrin.shaji-george@broadcom.com/

Catalin, Will: are you OK with patch 1 going through char-misc together
with patch 2, which depends on it?

Testing:

 - Built with W=1 and KCFLAGS=-Werror on v7.4-rc4 with GCC 15.2.0:
   arm64 defconfig with VMWARE_BALLOON=m, and x86_64 defconfig with
   HYPERVISOR_GUEST and VMWARE_BALLOON=m.

 - Ran the driver in an arm64 guest with 4 KiB pages on ESX 9.1. The
   guest has 8 GiB of memory. With a 5 GiB memory limit set on the VM
   and a process allocating 5.5 GiB, the balloon inflated to about
   771k pages (about 2.9 GiB). Once the guest was below the limit it
   deflated back to 0, and it stayed at 0 after the limit was removed.

 - VMware's internal ESX balloon test group was run against an arm64
   guest with v1 of this series, and passed.

 - x86 was only build tested.

Origin: this is based on the VMware Photon OS arm64 patches by Cyprien
Laplace and Keerthana K, linked from the individual patches.

AI assistance: parts of this series were prepared with the help of LLM
coding assistants, namely porting the Photon patches to current
mainline, and reviewing the hypervisor call interface and register
usage. I have reviewed all of the code and take responsibility for it.

Jerrin Shaji George (2):
  arm64: Add VMware hypervisor detection and I/O port helpers
  vmw_balloon: Add arm64 support

 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 82 +++++++++++++++++++++++++++++++++
 drivers/misc/Kconfig            |  6 ++-
 drivers/misc/vmw_balloon.c      | 69 +++++++++++++++++++++------
 4 files changed, 143 insertions(+), 15 deletions(-)
 create mode 100644 arch/arm64/include/asm/vmware.h


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.52.0


