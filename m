Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C775606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rf0RHc7R;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hisrSgLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FnSE0iyp44EjVaKkji+ndQfiZVFtP3AKtmg4GE0Y+rI=; b=rf0RHc7R4Z+WHW
	gDqzME7RsHWDLzNlNcAidy5Svf2ARDfzUWylRPxWryejt2msvZ5D2IdZNm8978+DE5ge+Li+j3ucm
	q/w68q3PtRq02VxPa/zsxVIHbYKDipcYUAekZy8s0aO5bGKLwi2aqrjf4BE/XGMtnxP0dP/oUBbdc
	FeOHDUDhpDqPb99WmxHXS5KwrMC7PHEpv73Ix0781Oor4njQ3lxDyUicXoGarB7esP252J80BG+iy
	bfnsOFX3KVJfbwfIT+tOCe16cVjkPvOxJy4fcv3CKrnmM7zP/Z7N5qFPHvpvKvPD/oHcJOOt3qM6u
	9o+W4lQrAq0SwPiwRreQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUkG-0000000Hazb-3BIW;
	Sat, 26 Dec 2026 16:35:49 +0000
Received: from 011.lax.mailroute.net ([199.89.1.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUkC-0000000Hayx-3CWe
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:35:46 +0000
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jxSrw1nRSz1XM30r;
	Sat, 26 Dec 2026 16:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798302941; x=1800894942; bh=FnSE0iyp44EjVaKkji+ndQfi
	ZVFtP3AKtmg4GE0Y+rI=; b=hisrSgLErqVonw85bl9+xLZMdqWPRbhiTRm8uOlQ
	cD7jbJyz0b7VpAhAVe63gUkFb3vlBZ+keXiTPzV1b5mXnmXJzRFlF0l+zZ4hFj0o
	qZb8uPj2Xkkk8fJ9tKjy3oRFaYSPJrbZQHT1wAzXbSM+SXsQioqZYk8TsaBt3bub
	36oDhA77zplrwjYyfp7hVcezjrvd4uMo7kfzeXMpyiqhTbvjXjYXDu35LJ9TB4rg
	Wukw3IE9LIH8xg5T+M09RsIzQvtltG9GVA9XGdBTGMWS92Oyyuhv0HyJqFLn4Y9b
	D6lirnPo+cn+iaS9bzoMqSg7hM5A/jezrNWmSnYxBNcuhg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id y5d-KqT1ytWL; Sat, 26 Dec 2026 16:35:41 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jxSrr1jNHz1XM30n;
	Sat, 26 Dec 2026 16:35:40 +0000 (UTC)
Message-ID: <aa107a0b-0eef-4ebf-9238-c9e7d835eeb1@acm.org>
Date: Sat, 26 Dec 2026 08:35:39 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/15] scsi: ufs: dwc-google: enable AH8 controller power
 gating
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-15-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-15-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_083544_959306_EA55D7FB 
X-CRM114-Status: UNSURE (   4.42  )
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

On 12/26/26 12:19 AM, Andr=C3=A9 Draszik wrote:
> Enable host controller power gating during Auto-Hibern8 on Tensor G5 by
> setting LP_AH8_POWER_GATING_EN in REG_BUSTHRTL.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

