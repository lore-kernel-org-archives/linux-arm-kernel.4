Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63439606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RrUkVmRH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtKQSkqq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AR10iomPaTv+D0Ssj5Q2CVRCKiki6X9ODC9ESM0EDBo=; b=RrUkVmRHlf/Ttl
	dc2y9BjEceVKy/y+xeJP7LmqjOUNqYoWU9LAqcE7Wv9alxMNWi3pdKhgNpca946tCUcYu2s45rRaQ
	nbGxUuA+nYu+NBGirjWVCYKRpKxZfA3/j6hUAcyasVkZaAf9RuaPH9vV5Ct/N21mo7XVKYndzFNY0
	pgsSor0aP8Jr6QiO0zRDp35SG8YQzrVufVTHrgeB3RQSF1o/M2iKUcw8I+L200ynTN/h5+LiXvLgM
	jkxtQMfSNH7q8cWMKOVxUvkTuQFKtC+52Fio5Mo7rQMq4XaQ3BOFVjKlXCyQmENcrfHkJk2qSzsdd
	zl74vlEwHjlhAZb7oEDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLBI-00000009gLt-34nZ;
	Tue, 15 Dec 2026 05:34:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLBH-00000009gLj-1c03
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:34:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D0D834432C;
	Tue, 15 Dec 2026 05:34:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB681F01564;
	Tue, 15 Dec 2026 05:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312870;
	bh=AR10iomPaTv+D0Ssj5Q2CVRCKiki6X9ODC9ESM0EDBo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gtKQSkqqe0wzu9sofirYj4a702E2pdDQiDdlS6+th/ulh4188//7+seS5QEInT1C6
	 2tmh4QsuNepuZ1p9GaWRhDCI4MP674thpTAOB9HUPzoph7MD6f0fTTWQPJ+NRagxkH
	 y9cSMrn2qkB/x+TeOBsluUonHXV/GFFtL+MVX72xE1EolpHqAy2kcQkS1KdVSdUg8U
	 xz8Tb3XfbR2tJBehMLftB/D59eY+4Np10vXbVGkaopmRPDDorNNLfJpRhmzMS/yn+h
	 CmM7n4LIwvzemVaMuE8fkktpazqz4FyIAXeHKo9Tksvd+DxIkwPjmR9rN3bgkjxXWh
	 jehwjmkPKTKBQ==
Message-ID: <dc29e41f-48c1-4f07-ad96-0fbe57555644@kernel.org>
Date: Tue, 15 Dec 2026 14:34:26 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/9] ata: Fix probe unwind, DMA, and lifecycle issues
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Grant R. Guenther" <grant@torque.net>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Alexandre Torgue <alexandre.torgue@st.com>, ATI Inc <hyu@ati.com>,
 Francesco Virlinzi <francesco.virlinzi@st.com>,
 Hannes Reinecke <hare@kernel.org>, Jeff Garzik <jgarzik@pobox.com>,
 Jens Axboe <axboe@kernel.dk>, linux-arm-kernel@lists.infradead.org,
 linux-ide@vger.kernel.org, Mans Rullgard <mans@mansr.com>,
 Mark Miesfeld <mmiesfeld@amcc.com>, Niklas Cassel <cassel@kernel.org>,
 Ondrej Zary <linux@zary.sk>, Patrice Chotard <patrice.chotard@foss.st.com>,
 Stefan Roese <sr@denx.de>, Tejun Heo <tj@kernel.org>,
 Viresh Kumar <vireshk@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211114020.3542807-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 20:40, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series fixes nine probe-unwind, DMA-mapping, error-handling, and
> lifecycle bugs across libata and ATA controller drivers.

I applied 1 to 4, 6, 7 and 9 to for-7.5.
Patches 5 and 8 had comments from Sashiko that I think are valid and need to be
addressed. Thanks!

-- 
Damien Le Moal
Western Digital Research

