Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDC3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l9boX0FH;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nPde5i1q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oAZgkWTGsqP9xwjhSj1gOV4W0UYLd9pgyayRZeyiJtI=; b=l9boX0FHENR5fW
	A7PQVbVViX2nB9VMhNER9XkJ9/ijvsXgQUM/ax0WU0amFtJyNmqxcD7VvaOp0bHz8N12PU2c9nbh0
	pbKwIjTU3yqRQhJW+U2RdepjsN1tI70q8Q+ATzO8FHuMbOd5io0BM8SrTLTbl7GMY687VN6uPThZj
	1pTiPTJoIAcZndQBIPxuUaZfuIjoFSO6kE2d7iNVwok/DSBQodrvxtNNuev3uU8z/qt3KH4nOr74y
	aJmCZIJHnxGQpL1Q72YLqvBdDYNrF2VWb7eDcYgnp4ezSczzyQgsrPc4Jcn+AHzgeuCbBfvepIznc
	ya/8RnlC8emqfpkNH/Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3b5-00000001M2t-3RBn;
	Fri, 11 Dec 2026 16:35:51 +0000
Received: from 013.lax.mailroute.net ([199.89.1.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3b2-00000001M1s-18Sw
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:35:50 +0000
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jmFYv4SXGzlfdf8;
	Fri, 11 Dec 2026 16:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797006944; x=1799598945; bh=oAZgkWTGsqP9xwjhSj1gOV4W
	0UYLd9pgyayRZeyiJtI=; b=nPde5i1qlX1TzsYWiUrnJG1GZTfOaJjUz7Rk1q/S
	ZKJXtTvL+p0DyPQffrojF1yIFNErUPdRFQLAplPiU5frB2ZKhUlMaCkcj0TiDJkU
	aON7zha0LpaiH/81pbxcuOt2p8BA8ysvn8OOwmLXveeaHC8Qw8BHgQvwHf+3zKoq
	XQjmooR37J811nb09mGsdTT8odG66CrP1DtasGE9q5B9sRqf01yZAQJW8WU1yzn8
	pBvt0Ci24ezyr9M4Z/6+097Xno6+K/NdaiD4i0ItTBgUxgHG+0pdzahci2Oq5eXZ
	GlSuKo9rfZWoeUDMXMt8BLMnWwCYQTlmIPv1rJXGzTnJkA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3FhB0gLTJOwp; Fri, 11 Dec 2026 16:35:44 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jmFYq5B2WzlfhPd;
	Fri, 11 Dec 2026 16:35:43 +0000 (UTC)
Message-ID: <a90df54d-07a5-497e-9b34-0d2975fcb7f7@acm.org>
Date: Fri, 11 Dec 2026 08:35:43 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] scsi: ufs: Constify struct ufs_hba_variant_ops
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Alim Akhtar <alim.akhtar@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Minda Chen <minda.chen@starfivetech.com>
Cc: linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_083548_324548_2978329D 
X-CRM114-Status: UNSURE (   7.18  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 7:55 AM, Christophe JAILLET wrote:
> 'struct ufs_hba_variant_ops' is not modified in these drivers.
> 
> Constifying these structures moves some data to a read-only section, so
> increases overall security, especially when the structure holds some
> function pointers.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

