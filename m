Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7FE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1/6kJ+d9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoLKeTYA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mGjOXhru9odFTFBK2/dhWOD31TTcjN8PFeBzURjp6B8=; b=1/6kJ+d9TImfx0
	dXDdH6jWvwhVVCtOpaxVGGoYAwD52EFamh9aAbFkLfD9xwesawKVVyJiIX3ObZ+CGgFVwfVhC3ur4
	DvAwfE8GPUcyMKjNaStcG6WLJZlUTCV/G+/atHjdTLdEdM/vNeCpQ/tgVsQAFo4OJhle0H+XCyIUw
	gyv94Pau9OtRdE6khdGn/ze4y7CT5HPTH5dNl/mCJxwdjMC5TNo/JvwCPWew+j742RnNXNQ9IysI8
	CcrpRaV7siX19K7KdcS30Eag41byc2BTcqFWh6XMt3zRLyB+DCcLYAn5qwK0GVFq/JlVcfckaLmqf
	NkSXfSie6JzOLdXQiN1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAE-0000000Ep01-3w1m;
	Wed, 16 Dec 2026 18:55:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduAD-0000000Eoyy-3o4f
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:55:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F1F646838;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5499F1F0156A;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447345;
	bh=mGjOXhru9odFTFBK2/dhWOD31TTcjN8PFeBzURjp6B8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aoLKeTYAqNcyrsXSiAbajmHHU3i3TTqOswtZzVybbfaF0z/PHejHWN6NG2ptngjqE
	 PdyXZu0wnGbTGd8n20iAELvpa+tYX0/AAOJqtYQNG3tt/IDDiPNe8yY6CqpAErlUbz
	 geNY0CESYI8DxD3GOv3ppY7Uu24nOuYSQh2NhxXYPvJqzFobu66dBaO+eIBF3zlqDf
	 jelmTTfizGlV9DDDx7a+Tii76qa+LLLeK3rxC2ZG6D9i4IxTRg+rsVEl6HAiEcAybH
	 0XoVMZ8FEi5PTa5hX31HlWUhD/hWmiNOJOacPfj03XKKoYOdabs8DDB0aTKcNAi8tn
	 QmYanJ9RUk71g==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Subject: Re: [PATCH v2] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
Date: Wed, 16 Dec 2026 10:55:34 -0800
Message-ID: <179744729923.1095271.3988712970485563615.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100559.1607674-1-fuad.tabba@linux.dev>
References: <20261202100559.1607674-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 10:05:59 +0000, Fuad Tabba wrote:
> KVM limits a GICv5 guest to 16 ID bits, but a userspace write to
> IRS_IDR2 accepts an ID_BITS as large as the host IRS's. Without
> two-level IST support in the host IRS, KVM backs the guest's LPI IST
> with a single kzalloc(), which warns and fails once the IST is larger
> than KMALLOC_MAX_SIZE.
> 
> Reject more than 16 ID bits. Userspace writes to IRS_IDR2 are new in
> this cycle, so no release has them.
> 
> [...]

Applied to next, thanks!

[1/1] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
      https://git.kernel.org/kvmarm/kvmarm/c/1de67ce19280

--
Best,
Oliver

