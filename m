Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB631606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EOHjZYJi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YB9/x5b3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uPxHwgJAdRdtpXVZCmD9PxcS7E+dUTv+WGao82J8ecM=; b=EOHjZYJiHPEAMRrM+2+KMrh7n2
	7EN5vf0onAknGOYqq3flSat4u2fob/tnMiFYW684wpexIxcskOZlAYucjAN7rhloDJZrI3EBOBv6i
	honMVV1RbJm1GMIQ7phx5TBT6wBtKuT+aY9iN0OlerHrNnLQtHGvdHrsp+ZCFOmvXcjxZzWDGj0Q8
	DkSrOduXL34DpNBsz2uBEQrQMLvHVgglrvX/6t2z2B7Ywi77tZwx3/nO//6wz9xLxiG4lMXvgDKqN
	MHc9k2aewTt1OZ3uuMRy/RX6TCZ/b/t8iUSwUTcydDnP+0711SFhbsPVMgOBZBEEClHdDFXsNYz50
	QUjoXiBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ8B-0000000AG1E-2rnQ;
	Tue, 15 Dec 2026 10:51:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ8A-0000000AG0x-2lde
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:51:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A34DE60091;
	Tue, 15 Dec 2026 10:51:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2821D1F00936;
	Tue, 15 Dec 2026 10:51:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331897;
	bh=uPxHwgJAdRdtpXVZCmD9PxcS7E+dUTv+WGao82J8ecM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YB9/x5b3CsU5jj7+m8sYOqB9fr1pa6dq5kiwM76otqtjc8z9ZJXwSy/WfDJJ/naqu
	 Ov3sOaFVL7ASAveHVD6BUn66BHOAC2NEVacHSw7Qy4nxIF3NYkaix2Fi7mnt0DYILf
	 q7IHmtMLSJUebBCRXUv9W/TnlYlmNsFXRxK242L5gwacRBOPs2gDIjEmGSvseGiH8k
	 kW4yuBzdxBaPhfnlVH/Gv4YqoSeAc6z3slZ4DzAiXHOuZ/cjI4TllHvJWzWolX1m/6
	 yHc2j8na36x1ga2ztnVRQQzt5utVMwrV0q57pE2SO4zzl7A6IWJJ/OInFMr77pNjKX
	 FcD3841066glg==
Date: Tue, 15 Dec 2026 10:51:31 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Christoffer Dall <christoffer.dall@linaro.org>, 
	Jintack Lim <jintack.lim@linaro.org>, Leonardo Bras <leo.bras@arm.com>, 
	Wei-Lin Chang <weilin.chang@arm.com>, Yanan Wang <wangyanan55@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Usama Arif <usama.arif@linux.dev>, stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Unconditionally top up the mmu memcache
 on user fault
Message-ID: <ayEbpjGg9z3zkXf1@gremlin>
References: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>
 <ax_5V6wh9zQuTesm@gremlin>
 <875wwvobud.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <875wwvobud.wl-maz@kernel.org>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:18:18PM +0000, Marc Zyngier wrote:
> On Mon, 14 Dec 2026 14:39:11 +0000,
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
> >
> > A gentle ping on this one! :)
> >
> > There's an existing bug fixed here (and no measurable cost), and Usama's
> > patch [0] relies on this (it happens to make the bug that this fixes far
> > easier to hit).
>
> Please see [1], and specially the last paragraph. I mean every single
> word of it.

Ack, OK will resend in NY.

>
> 	M.
>
> [1] https://lore.kernel.org/r/20261211135514.2777344-1-maz@kernel.org
>
> --
> Jazz isn't dead. It just smells funny.

--
Cheers, Lorenzo

