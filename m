Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87CD606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ds2bAg24;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=V4HufmaF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5mZvvOYNfkpm96fJXKD+FV11Fy9f19bWz1NJTJ0Mcp0=; b=ds2bAg24wz4fxZ
	9t2HIDw1JbnVHoJpG9hkaTp+k4SROMJ6N10+UJEAr+pk8Ha1wpEVBoCSX9MpWGv0IL/DEKyKg/hL2
	HZrTs3ZB352x3cUgChyQpNtzfFyC7gBvMqK7E4yPU6p243scP/hhSNcW8ZsAB0HFQK+yv12WbYHpj
	9RdUkKhNH1+OSSNT9pKiAvyWfvcxNTGbroofAofZ2yjCZnaI/qrPJpafxaz75OphGZyT3TuyTf2Le
	smLf8hDbgthEScClpFZFkjuF2ZRvN9hAa3LhqT/OKk4gpopA9V3qi9IJ0lWzb5r8sexzl6BhOjabE
	/YX36GYKr16OwEoBGR2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDeX-0000000BKJt-2gVR;
	Wed, 09 Dec 2026 09:08:00 +0000
Received: from sender6-op-o11.zoho.com ([165.173.180.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDde-0000000BKEi-1yUi;
	Wed, 09 Dec 2026 09:07:24 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796807210; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IzQUpOhSi75HgUxlWfS3kbcTJwrPhmUDp7+pZtwl8xNubRMhKnA8rv7dT20MrRBzmK9eyMaexGLdtowctfTjuoM3v7WAyY6cyvhMkAZctI0LD5RI9vcx1Xn1+LPRf9odNCkDpWxILp1L00TcyM0KY2pc7vnJcIF1BWoIK7OT8pE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796807210; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5mZvvOYNfkpm96fJXKD+FV11Fy9f19bWz1NJTJ0Mcp0=; 
	b=LPIzBPzCoX6xgr62Ajbo6svAqm+g1VWWTLgiCPp+RzpIraq4wuocc5ggtwjdvxHUDrH+I7JKHTd5RFTVF0D/s1Jblou2baNj16W4gjjn8bZpaJT1CHxNcNy6ae2wdc/8bEhmpDYwR8aHS00azn5IVPadWqRegmfDz/SRcL9AmUY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=V4HufmaF49uEdfQt6gBYaIIOm6lIolpv33azjfgE8+TpbjNjQtXio1NcnT0t1hMC/8sd/K7ECGxyTMpUM4WluHkqB3BvuRbI+NY5vl7F3WxDhRpWqPTokln334FEiy56H9ydV/6fZBY5eu23vJqnwFnANvuZWB62S5CkuMxjcI4=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=5mZvvOYNfkpm96fJXKD+FV11Fy9f19bWz1NJTJ0Mcp0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796807207063256.1217252527555;
	Wed, 9 Dec 2026 01:06:47 -0800 (PST)
Message-ID: <3e61b292-8ec0-4b49-8c38-67122ae89bdc@collabora.com>
Date: Wed, 9 Dec 2026 10:06:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/4] media: verisilicon: g1: rework VP8 codec
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Frank Li <Frank.li@oss.nxp.com>
Cc: p.zabel@pengutronix.de, mchehab@kernel.org, Frank.Li@nxp.com,
 s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, kernel@collaboar.com
References: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
 <20261208165810.58657-2-benjamin.gaignard@collabora.com>
 <axhjzQESlCqvTVr-@SMW015318>
 <5d341fa23b85b653efff853f2d241285cfa2f86d.camel@collabora.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <5d341fa23b85b653efff853f2d241285cfa2f86d.camel@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010702_581263_5E9A448E 
X-CRM114-Status: GOOD (  14.82  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Le 08/12/2026 à 22:16, Nicolas Dufresne a écrit :
> Le mardi 08 décembre 2026 à 14:08 -0600, Frank Li a écrit :
>> On Tue, Dec 08, 2026 at 05:58:07PM +0100, Benjamin Gaignard wrote:
>>> The codecs implemented for G1 hardware do not use the `hantro_reg`
>>> structure to describe registers bitflieds, unlike the codecs
>>> developed later for G2.
>> And empty line between paragraph
>>
>>> This patch changes how hardware bitfields are described to unify
>>> the coding style across the Verisilicon driver.
>>> It also introduces a new way of programming the hardware: all values
>>> are first written to memory and then copied to the hardware in a
>>> single operation.
>> Are you sure that tolerate difference write order to register?
> The ip only tolerate raster order for the register writing, this has been a
> common source of bug, similar to skipping a register, even if not useful
> for the specific codec used in the current operation.

Yes it works very well on the hardware.
I have fully test it on imx8mq.

Benjamin

>
>>> This new approach will be used in the next generation of hardware
>>> to improve performance.
>> why? I suppose should be similar if use writel_relaxed().
> I guess we don't know what we are doing, and the doc says use that only if
> you know what you are doing. But to be fair, for codec we really want to go
> the shadow buffer direction as it open up bunch of optimization, including
> programming the register in ram ahead of the completion IRQ.
>
> Nicolas
>
>> Frank
>>
>> _______________________________________________
>> Linux-rockchip mailing list
>> Linux-rockchip@lists.infradead.org
>> http://lists.infradead.org/mailman/listinfo/linux-rockchip

