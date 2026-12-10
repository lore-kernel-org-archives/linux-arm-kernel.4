Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11ED9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MJsBopsz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTZJtcKK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=; b=MJsBopszGWvxsz
	PkfzeYhAG0zXNqaaIN1uN2AKOssDMAjca8KA598ZjPgHxjjz1m+IlVrMSp1rj3FBnH0YLMrpkzdau
	kcwycTstEnWj40JEmRuk9zaQBMLBn+pwAn/BNKeSONDS0N/bp+To5o/K3JpdWsqEciCj2hTCQeBP2
	fCw5hB5/8id+a0K/CI6LhhtXTWP9Sok0deuiuvVaiSlTy5wDpvNrGqDb8WAWVdgHt1E4V08BfZZLE
	k4MT7deYxacN0a7Mo8AXMwdY78/0kLCyz1buGOs/8VWLY0cQOMfTrbPQNw4XKNwQdiIMYcoFRYvPl
	bVWwUhJ8nmH4BvN6jErg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXTq-0000000DxG1-3VJo;
	Thu, 10 Dec 2026 06:18:14 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXTn-0000000DxFc-3wfc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:18:13 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1202413a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 22:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883491; x=1797488291; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=;
        b=GTZJtcKKML7A7PzgBSw1z32v9Syu05waGVxH0rN/bVor+MwMXwBabR+n16ZF/3Bhx7
         yjpgwJPiKcLLO+Lx5LUsgA5oRyTNM9np4FbdrCMZJcAVJnPDEHv422xAOeqF5EeSbFc0
         VvGVQC0TkIiYYdoOyy2nXPDEMmjwDh24uVUK6YHw4PPd3NCU3qQYGOxOyb9F6Kk5YWis
         XDgtxxKd2NoUytiTdW+0K3PcADIDYdafwaGTREulNCFCXyXhdq2U0lehJyD5uICAIzOH
         NI4V86+0SQ0H5e6JTKemgedfKOEQkm0D0vslHeK83Ikyzq/8k4ok1c9piMCu8LSefYdz
         qQSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883491; x=1797488291;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8dCdZzAhtxK6nm9IGKviy5RtwOAdK8+d4UKeu64d7Ms=;
        b=F4sttv95gW4Y1uzg/rNL0Xhx/PCzbZKqpAQqS1Gb7nyJtAmVmzk9WvhL51UOsqyGv0
         9FA+zG1S6yAKuNvxpIcHm7vbO2+rWphGLe5BozVhXzgd+sARK0XHFJBV6/khg+z8SXpE
         DHrqMBRSFunZS7pjyNa9YWAUvdL/iFVpNtz4ftSA72XIk+UNtpdiklb82zHTl+/b21Jg
         ezivFnfNxDEstHS7D5ZRYbzKP0vg1FENIlOOE2+6KZFq3mqYYHCvM/HVCw0sqVSxa0CM
         ekxn/tPgeE7z7FWp/ATidYtX8MFSBSkw338BhbIIsxJDYQW10vFE/mAW6AGkztFt8g5X
         wd2g==
X-Forwarded-Encrypted: i=1; AL+hErGGB2G1uxeAd2O81k+tnIZvLjjEe/SfImlWjNiaV5bXfpMvyT/mdOAYI0oxsdSeJgFf+IjIOZLgsMT6UkJ7yjQB@lists.infradead.org
X-Gm-Message-State: AB4q+uG82aSZo6EHXZMKELcOt5roGgczx/gTR3W+uuYGHmnHOp4DH1y8
	WalsLYgw74/RQ3WZSzvtfKSYmkDHIHVaYAr1G8CN9lmn1IjATy6OjnpI
X-Gm-Gg: AZFdTZdH9raN0SRUCk+VQor+nV+aw01sqnzRhrbPS7kmLWlDM02mFn0KV8RDgM2O3vv
	7JOQolyLmL+OyYoOizee+dUyedppF7ckDVLPWuIdTImkzPMcdg04moyVwkJGMqbrLhbxrgxLlAS
	aIF9H2ATE4EAYw9heBVvyoMSH9JqMpzs8rgim8nFwMbJDPk+7w/78bekErKlH/zHhilgGILLUcM
	1ppKbx7WQTd7W35zhA4mUGX+opNiZCjDzRUEbAWfgOFZG+kBu4qCXBzK9f2WPhX00+c11tLGnuI
	6SuSGf6S1vd8dkZkE4W6AmSwVZHzEFu4tYwz59/ekHBrArHOaZote81jJezoNJOR5C1ybCKmrsb
	9faoTYwq/e6c+GY2YskPZk1xx2tvG2xocN6CwEjMQxNhkNDSoByCF7ouSJZnRsB/8nPzhoJ/zua
	P9ika3Q9ZETSjIcIOk3HZPkCEXT/hwCRgmn89+gcxU+PFYBU/18mmm4jG7aOL3CPAQdaAzezfDt
	ht4jTX6tBJa8rB7IMuQVoF5GAJrctdZfRmgmei4teqH0qD05O+XF+F1u7LrNj4eKzD5eIoSeLN8
	BJhP85BLzqRDoSgwF84X6T44FUIEddw/ssroONSoiSYUFcn65De6wL2GMgjmkez8hAb5L5/WDeD
	lp9vIo/5FFQ==
X-Received: by 2002:a17:90b:1d45:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b86f5106fdmr5007145a91.36.1796883490766;
        Wed, 09 Dec 2026 22:18:10 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89ce3a96csm2370317a91.0.2026.12.09.22.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:18:10 -0800 (PST)
Message-ID: <5e397f7a-5434-4df0-8a90-be34d40d00cb@gmail.com>
Date: Thu, 10 Dec 2026 14:18:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI
 controller driver maintainer
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-3-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-3-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_221812_012792_A84C1D0E 
X-CRM114-Status: GOOD (  16.35  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I have the platform, I currently use it for my developpements and
> therefore I care about the clock controller driver and the SPI
> controller driver not being constantly broken. I would like to step up
> to help the Nuvoton team (not visible in the diff since they created
> an MA35D1 catch-all entry) in the maintaince of this driver.
>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   MAINTAINERS | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..cfceb0a635dc 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19982,6 +19982,13 @@ F:     drivers/nubus/
>   F:     include/linux/nubus.h
>   F:     include/uapi/linux/nubus.h
>
> +NUVOTON MA35D1 SPI CONTROLLER DRIVER
> +M:     Miquel Raynal <miquel.raynal@bootlin.com>
> +L:     linux-spi@vger.kernel.org
> +S:     Maintained
> +F:     Documentation/devicetree/bindings/spi/nuvoton,ma35d1-qspi.yaml
> +F:     drivers/spi/spi-ma35d1-qspi.c
> +
>   NUVOTON NCT6694 MFD DRIVER
>   M:     Ming Yu <tmyu0@nuvoton.com>
>   S:     Supported
>
> --
> 2.56.0
>

Hi Miquel,

Thanks for stepping up to help maintain the MA35D1 QSPI driver.
I'm glad to have your help with it.

Acked-by: Jacky Huang <ychuang3@nuvoton.com>


Best regards,
Jacky Huang



