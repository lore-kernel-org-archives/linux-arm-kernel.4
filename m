Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5939606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YZCjfu0y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzHVkvc/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oIP13XXwQSG3EAoa1xBnTNcnGDpG/K94HAl8AzoMcag=; b=YZCjfu0yB8YShdrkkeAsKrXgDD
	ClVsbqqAdezU4h81CwjrKUNKSBLUUZ5iyl6gI69Lpb6hv1lFCecFDgwiXvOTVEjcNEZMiJZXrj+am
	iI8XskkVJEPjp80qOOuLW26oKNaN0q6yfVbWOAJ4iIoK4LD6AH4YQmA3eGUQIZWkjSgnc6x4eXjz/
	QxwLFor/7gRJRz1dskdKmpmzMXHrS4zsN9nf1wnrg49FOcD2J3+5rGk32OFMrBCQoBtNkteoSQkGU
	xuw7T2dNPDDu8e1h9Oyi1qMZMD9KklXMckbYCPkKvNiH8+MCIcQZdcLYOfCk2r4R1QAeyZOJamMO2
	Rzx627LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJFj-000000070vM-3Iwm;
	Tue, 01 Dec 2026 08:30:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJFj-000000070vE-0ZLZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:30:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C63360F73;
	Tue,  1 Dec 2026 08:30:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796113818;
	b=n9/NpkYkg3pLluWHKpuMor+UYt1qgYBnqbrM6uYqlmsyaGKymPtRLe6md5lKjutu1fZX
	 QzaUO2oZfKshihrEwyB2X+UnFdv2bFQgD93hHzGMc9MFehqWqtT8zGOaQ4UlLuSfV5Fq8
	 ZFfBVO2E9TtDOsapgGAQClbMnR2zS5gtqnRNA/32mOt4Gz+JzTfZ320mF6kM1WyUzUbnA
	 FzO9JrO0+W9+Rg3IMNskhbq9IheSafKokIW2Te7zdu+eLU6fubFqRQfXLMkr3Hj7eLZ0w
	 kxS2uVDum6dLIL1LRmZBmcD2bJH3Q7F41kQCEqRgOJLh4mvmHm0EnwiyLMcRPanfXyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113818;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oIP13XXwQSG3EAoa1xBnTNcnGDpG/K94HAl8AzoMcag=;
	b=pea6CHLCKTMk+ezuToVtE03wozlR8AVXIvvpY/qfdAYPUwxPtevJD/pVRvtRSyzbVHQa
	 ZXiJtFfPsBg8cE7RmfhQ2agPUMLjEeNp2UJcD1brQ7MJhTrNFJPI/QgU9Xznk2I4uPZ+8
	 vnE/it/4JlMaxHZDenCwivFYSBYqMVpao6seBLRnCPQI0tfsqlN4cpFpYCc8X1K4LREDr
	 tT+UxUZkNMLt8F+h9NCpgoy+8Vg99bNUCweou00/+qUAX0XHc/RaYVyBpVyaodpXnodkN
	 9NCu7/0xdkpw6H/pIJ4lqwvo8/CTffufzjJ1FzVmUCFWXjeHY34/Z/zj/KRgC6zZqYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 671041F00893;
	Tue,  1 Dec 2026 08:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113818;
	bh=oIP13XXwQSG3EAoa1xBnTNcnGDpG/K94HAl8AzoMcag=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XzHVkvc/f/Skq3GiWpJTUKr4GP612Cd5dUwRywNKfi6axEtYJHayuoHXyIoZlIBQ0
	 iwhpibiUoSFcQu19Uw7xerihabobBSqkx1hYot8gHZln1k4znXLjMWikIjhjUs5xZZ
	 ij841mGICLYg3zrncx17dLTOqDbppVNSQDCDiI/FyNymcGn1Usi/Je+EehaiwBHtQ2
	 XxZjzP7Yfq113N5qKfZGHEBC6p0GCqkri4fMqHDysspTqNmoT8vM9XRitWpQiBL8tE
	 9N1VNYkGP55kSRDpqyPBxP4LRDrlEAAzKpYpDdqztw5xMbI7ZdQPP+LkyOP2oyG2S0
	 JLg1L6CGXJLwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0EA14EC6B;
	Tue,  1 Dec 2026 08:30:13 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Subject: [PATCH 0/2] KVM: arm64: vgic-v3: Fix redistributor region indices
 above 255
Date: Tue, 01 Dec 2026 08:30:09 +0000
Message-Id: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMPQqEMBBA4avI1A4k8Ze9imyhyahjEZeMK0Lw7
 kYtv+K9CEKBSeCTRQi0s/DqE3SegZ17PxGySwajTK2N0rhPbDE4lg3ZOzqwKIembJtK9VpByn6
 BRj6eZfd9Lf9hIbvdHzjPC6SRw590AAAA
X-Change-ID: 20261201-vgic-rdist-index-34b748750a10
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Christoffer Dall <christoffer.dall@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113813; l=1366;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=DTptzrbegRAMjr3R7ZpDuXtAgCMA0+3Po8kieSZbywY=;
 b=lqsoFWZtpTtipnaeo0QA6p5VPhQvSE+u/4ytVbhH5JDcSqzrlPqWlpARtxCuN3rm2zweqSPXg
 SXUFHbdAw8dCcjLhMWiibpmXmD9pyVcTJeEQ1tD+EyIae4R/guAJbup
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: raffaele.tranfaglia@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The index field of KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION is 12 bits wide,
but kvm_vgic_addr() keeps it in a u8, so indices from 256 upwards alias
indices 0 to 255. Reading region 256 returns region 0, the first region
can be registered with index 256, and region 256 can never be
registered.

Patch 1 keeps the index in a u32, the type the redistributor region
helpers already take.
Patch 2 extends the vgic_init selftest to cover index 256, which fails
without patch 1.

vgic_init passes with KVM in VHE and nVHE mode, in an arm64 guest of
QEMU TCG with virtualization=on and GICv3. It is not tested on
hardware, in protected mode, or with GICv2.

An AI coding assistant found this while reviewing the KVM/arm64 ioctl
paths with me, and helped me prepare these patches. I reviewed and
tested them myself.

---
Raffaele Tranfaglia (2):
      KVM: arm64: vgic-v3: Don't truncate the redistributor region index
      KVM: arm64: selftests: Test redistributor region indices above 255

 arch/arm64/kvm/vgic/vgic-kvm-device.c         |  2 +-
 tools/testing/selftests/kvm/arm64/vgic_init.c | 13 +++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261201-vgic-rdist-index-34b748750a10

Best regards,
--  
Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>



