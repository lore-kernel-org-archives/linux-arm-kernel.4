Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3506606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uBZy7iW1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASkWemd+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v/pIlC5ID7zKdnqwjgIg93OPHOrnI+C+37tXr/KResI=; b=uBZy7iW1ajzYyq
	r1Q3MtldIkeqWS20lN7VH0Xk6ruyCT9CeLN4KcsS+/3mh4c6JhRlvLOKpqUBC+8tbwjbQ3wa/vsPL
	cXW50tqrdsKlesXMK648fcuyvR/o8LtE5N9plR2UyBWyBJibgh9PtO3eBKCrDB7Rk5GCbwh0oEfWX
	IQ2qh523bUzJVbKsKI4etzqSvJUfLn0HlX5+1FbACLeCF9d5UpV5aIZQCLD18+RiA+8KjBDF1AEqV
	tELmvjcHi2BcOjuN6fqR334L0OqDRLP738RoYiHydGAJXbyX6qJwnMQunELo3u6ApMBSDsEZkpmd2
	IkaLx4ZlPNOfTgQwkFNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVLv-00000000n2Z-0bXu;
	Fri, 04 Dec 2026 15:37:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKf-00000000mpf-0NF0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:36:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5BC541A38;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99AD81F0092C;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398580;
	bh=v/pIlC5ID7zKdnqwjgIg93OPHOrnI+C+37tXr/KResI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ASkWemd+YvLMHmjOvtfdsabOtgEbOtHXfMr6ted6dq9WUAJ4VFy7uLfMy5uB5JjYv
	 2xfzNqniVNhkeeO4sHW6EQTFvuNMZUjS5Zxt5/lQ9rjPOjYgRqIxiI5llucbAEc2q9
	 7cQpT82dv04q25b4BnljCsM56t7fqrFNHpBpIIPcinOESpANKTDOLt/O3fNkRK9uvn
	 1x/QGNuVZRyUgURXJZpqR+TTSP3PpYBZkdnhQB6EYR1DnuVgpi9Ke52ICBP0NGFNvd
	 DHXbLw9mXoD+KnVGNSHFuwgz2wbuoAI2r6Z/FTo08oR5VP7k6vqYLFKJ9/mm+OZQUe
	 V/GnrPlgB88Aw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKc-00000007BHq-3F96;
	Fri, 04 Dec 2026 15:36:18 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size
Date: Fri,  4 Dec 2026 15:36:11 +0000
Message-ID: <179639847298.1420428.11091104148713749935.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123182312.4842-1-maz@kernel.org>
References: <20261123182312.4842-1-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, maz@kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, dan@pereq.eu, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 18:23:12 +0000, Marc Zyngier wrote:
> Should a guest be slightly foolish and submit a S2 TLBI with a TTL hint
> that describe a base granule size smaller than the host's page size,
> we take the resulting size at face value and feed it to the S2 unmapping
> code. Which legitimately screams about something not being page-aligned.
> 
> The architecture allows us to drop the TLBI on the floor, as we don't
> support a S2 granule size smaller than the host's page size. But it turns
> out that doing so is proving pretty hard (we call compute_tlb_inval_range
> from a number of places, none of which is amenable to an early out).
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size
      commit: 8980b5ce58246e7663ac73f1ae73492da1b6d554

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



