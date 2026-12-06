Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C621606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IGd/3F1q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpG2D8u/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3vqMOEvSdtlL8E/o9H9HuIsTBjxGi+7/F/0W4usYJvY=; b=IGd/3F1qZyb/lF
	qVVUTAbZUCqyslTfAeqJcXEUPAbO9nGM0ZHJ5mWMl1rsKQRWYfUl5/wBA+o7kwKINYpNIUJcJ98wK
	SbOn29YrGx/+Fesx5JS1kOVDUy2wS76AmLgJoI9+yIdIuFSLogIxgiD4nvxOfaiMk5R8kOwBmALRa
	+VDWCbr+JVGd30KV5xw2FuDbwitV1/Mg1ZbiRGU71zjN5XIS0loCUgxLgf3P7c3QiRvfAFNhRQFTs
	3pyx/3hZcsJAMyVxmMnFEmTG/o67l3tCQ8NIFts7HMfYfhRwuBg1vkgMARMqO2LR5/MnXRdFPx9sI
	Y2jhYaCB1l5haCc1MQtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJiU-000000044W5-3Hg3;
	Sun, 06 Dec 2026 21:24:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJiT-000000044Vp-2lqR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:24:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F4D6418F8;
	Sun,  6 Dec 2026 21:24:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9773E1F0093B;
	Sun,  6 Dec 2026 21:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592256;
	bh=3vqMOEvSdtlL8E/o9H9HuIsTBjxGi+7/F/0W4usYJvY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PpG2D8u/Mysr2ydNVRqjUTjxlrYKjJLfXJscJjCrC39uNCoUOlUMui+IRfDJ0JyY+
	 vBYk6uI580XLZsSKekgA/yV8cOuLJ9Eg/u3rrcN/tRBNuZ7fPefImvKubz5ImSqtQV
	 4oXql2koCWR4NofQvdElkg4Ca33ybLBGyBlf32Ru3scFsFlakXJmladn7AioVZF0Rk
	 sCrsqFHOUl9tzOwuUK1D0oZZzxV0XpmwCrQSLOLA2ekzv6Y4z1qRtkGCSUlL0ojTew
	 1/5N3QLDBPEbtPpuPopJ/LBbbZMVlqj+tmtnC8BmJ5GoewaBDFdIhm4WisfXrlIIqJ
	 E0rDSGWdEvr8A==
From: Sasha Levin <sashal@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Sasha Levin <sashal@kernel.org>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 7.3.y 0/5] KVM/arm64 stable fixes
Date: Sun,  6 Dec 2026 16:23:56 -0500
Message-ID: <2026-12-06-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205104117.1431915-1-maz@kernel.org>
References: <20261205104117.1431915-1-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>     - Bound PINTID during ITE table restore, avoiding the possibility
>       that the guest plants an out-of-range LPI INTID in its own
>       in-memory ITS tables prior to restore.

Queued the series for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha

