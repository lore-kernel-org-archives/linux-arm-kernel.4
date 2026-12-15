Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFD3606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 03:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ON53hjDj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgUGc8C6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:References:Message-ID:In-Reply-To:From:Subject:Cc:To:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ogn8kyM5lmAY6EUgONunVPy+VJ02BBcRIOcrIsGRVx4=; b=ON53hjDj+LDGGyGS12McEtNNDt
	ZoeSYvei65FWjYgRQ9ibMqwwtmCypWO18mLQpev3pPOAYvhMdTjMkfl0euhJcQHaEwpn8OTzvlPIv
	gGoSO7sw6JgxPi5pzpaOCzxqi+BkR1EjgE1DXn8P9CBuIpt3XfkR55U5fpP8lFsKi3g0WPubCqtmn
	P5sFPkDTp4RhdGG8MzowxEqxvSaTW40/haRUvHOUluwMdf9Q9QSFG947L4OyYo+0SRh1j44I0tjqk
	O6ZmYrHh9qRK1uxLQ+nhKcBqwpU5epeH6t6DFFYpWX/4qBwMjbmk4vEKrtEDeXVOheoNXW98yAzL5
	HK31BLwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJ5m-00000009WLp-2WKe;
	Tue, 15 Dec 2026 03:20:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJ5l-00000009WLQ-2ysM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 03:20:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5EA361D26;
	Tue, 15 Dec 2026 03:20:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E601F00936;
	Tue, 15 Dec 2026 03:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304840;
	bh=ogn8kyM5lmAY6EUgONunVPy+VJ02BBcRIOcrIsGRVx4=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=PgUGc8C6eVqWeuGy3vM8+VfB+awR9vyKljHGRIofFUGNfmb/WqbTKceIlAnyqTBDP
	 YEciUxT3o7RysHEe51gSfmEvee4NjXduvt8yCjJTg0XsZ3bwkcv5yNkVLJkxqU5tYV
	 NxRghXEoVaieX/nZjuza6Nsxuu5Hhs+sm1IKVX2p7xLKbNLVN3GFWKavo/2DkOE45y
	 ukS05xeJO1woCEoG+7cguzoz2lF3XIZEm80I/1f1NBmRDTjYLI78PeDjdisIYH1gGH
	 5lIW5RM6dbOwepSZRzxZ+8MMErRC5ryRMhBdONAHTJ2Uxyd/SbyxQNFaPQtqJF6HHn
	 Jk4j5YTZ+BqYw==
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Cc: Pedro Sousa <pedrom.sousa@synopsys.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
  Ajay Neeli <ajay.neeli@amd.com>,  Alim Akhtar <alim.akhtar@samsung.com>,
  Peter Griffin <peter.griffin@linaro.org>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Minda Chen <minda.chen@starfivetech.com>,
  linux-kernel@vger.kernel.org,  kernel-janitors@vger.kernel.org,
  linux-scsi@vger.kernel.org,  linux-samsung-soc@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] scsi: ufs: Constify struct ufs_hba_variant_ops
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
Message-ID: <yq15wwv6xhg.fsf@mail.kernel.org>
References: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
Date: Mon, 14 Dec 2026 22:20:38 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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


Christophe,

> 'struct ufs_hba_variant_ops' is not modified in these drivers.
>
> Constifying these structures moves some data to a read-only section,
> so increases overall security, especially when the structure holds
> some function pointers.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen

