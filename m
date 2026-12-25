Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF95F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 09:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vOFDBUM1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFx+41A0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zz71HshbOt1SdW3M/DBj1wyvkDeMLybyjMOgB3qrbeU=; b=vOFDBUM1zoAGWgDVZ37KmZ2EoJ
	+NPygjRRmA6ipjj8YnOL3QpwGKpiyexMjWOY827lvCE5M8tLozFun9vk+YK+mqTpPw1gWePA3S2mA
	DJ/IBNVKlzCeMbC59eOjKVk7NMPiVjtsR05M/R3vHBIoyND5VepgLi+g8qCdVf0/kwyeglWwxkx6w
	Q7CMRS6Xqu6sWMSp6f/mgQg2HXrsbNqC1J1HEOG7Be224GkJt/hINjAccYsLPmgdQV06MFp6duqDB
	UIQi/UeZVujccrjwh1k7oQx2HCKbix+sMQTI+vCas8H3e0FfzWfprSWtWv2D0hMhgEgHScCduKPAM
	h1We0vzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1hn-0000000GCKQ-3clr;
	Fri, 25 Dec 2026 09:35:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh1hm-0000000GCKK-2LuP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 09:35:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 099F6423BE;
	Fri, 25 Dec 2026 09:35:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDB3E1F000D9;
	Fri, 25 Dec 2026 09:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798191317;
	bh=Zz71HshbOt1SdW3M/DBj1wyvkDeMLybyjMOgB3qrbeU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IFx+41A0kf0rFF//4TtOgv3HM2+UwpXdqDuu7twkkUOU7aF9Wfep+3JSMzZsafbMN
	 xM0FcjTLVFTgSr0KkICVwRk3+z50430QRhvgVM/fLTtMKCEbkOnj4VckENBeB7Ap5l
	 HyXAlh17JgKN5wkR/0W4y/oYpFItMPTpKQc7wPFbRL3SJEi8de6/c37Hcvj9WGxM+F
	 ZjpntIRANprPd5CmxsFQZIGZpLpEYLsQwFJcl0U9MulU/2eZhNRMGM7vZYld2Hz64t
	 184+lOPQnAKBVznlfPVsapxv5k217gfKrtweS6alFRQ2jof/QFwcvnpmhB+Gv0RwsL
	 s0939DSNuFyRw==
Date: Fri, 25 Dec 2026 10:35:13 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Wolfram Sang <wsa@kernel.org>, 
	M'boumba Cedric Madianga <cedric.madianga@gmail.com>, linux-i2c@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: stm32f7: reject an oversized SMBus block length
Message-ID: <ay44U1ZSexVTcJQ6@zenone.zhora.eu>
References: <20261222084021.896686-1-liuwb@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222084021.896686-1-liuwb@xiaopeng.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liu,

On Tue, Dec 22, 2026 at 04:40:21PM +0800, Liu Weibin wrote:
> For SMBus block transfers the first received byte is written to the
> NBYTES transfer counter without validation. The remote device controls
> this byte; a value larger than I2C_SMBUS_BLOCK_MAX makes the controller
> receive more bytes than the smbus_buf array (I2C_SMBUS_BLOCK_MAX + 3
> bytes) can hold.
> 
> Discard the transfer when the reported count exceeds the SMBus limit.
> 
> No hardware testing was possible; verified with a userspace replica of
> the affected code path in QEMU.
> 
> Fixes: aeb068c57214 ("i2c: i2c-stm32f7: add driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

As I mentioned to you or your colleague in a previous patch,
I do not accept off list reviews. All reviews must take place on
the mailing list.

Andi

