Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C09606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 04:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LGGhkF+Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUULsCfJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=; b=LGGhkF+Qp7jEDh
	CHhcY+svGsrOHyc1Xs0JjfUT43jZYzjDNImADA7NqNBLdrOGmMTOGStHMgs1N4+ARujbRqpYUTG9p
	neZ7L4tkPE4TP4hu7EsKNWRZO/yy3Ixpb37Z5Rwhg81HQqhxeZ76yoYZ8F/hNkAD2/Wh5bg+XwMr/
	3gU0d1FuPe0y3wfYyrIQ4qxMmRxWODaw+WlEztt8nE1hmic4cjxCI7UrvZ8Gz/Ij2Qp11rujZAS3g
	HO9sA++GXpCejIziEAlEG6fAvlfKFFYemXeY9DHPf4buV0tFKskH0rn8XoKe3by2iNmGB5JVVm7FE
	xyJ7L8djf+rNBwr+X5Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgFN-0000000CLfT-1eys;
	Wed, 16 Dec 2026 04:04:09 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgFJ-0000000CLeB-2RrU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 04:04:07 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 46e09a7af769-863208c7496so496522a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 20:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393844; x=1797998644; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=WUULsCfJJV1cdTqmLT8s1zl/zjklM0Dk2vbfJneyMAzh/Boli9p3s3/VXfpGnhipvk
         /LWVYfgPgCH7jlYDBcephuqUpfFeLpe/EHWnDT3nV5gGLcbErTaEZoShasBT26bef4hZ
         859Mn4Q0+0EHJyXm7XScTyCIpvxeq4BKdKYL96N/Uiv+7DcfF6sLYh7YHYXYzxIcCIM8
         JWEM7uflLuwTslr/sUVngMudRLbSkkmXQIHqxhSKV5RbGufn7BpoW0s4SEuopIyp0XQs
         bzAqFAqQ2Gkmwwa8MPlQLNzvhLCMYHcYD+ZzMreUF4dBxXFIHrfCK2x7OAFX3pznfu/s
         l50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393844; x=1797998644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+3oME6QpGULjWJr2gAYKF+aIsPyJKpDYEE5Jv9FKuQ=;
        b=M8p4zr+YcYwS+1KFlSEAsVXDlf4YPf+AK6g+xuXe6XcqFK2BJ6j3Qiwh2lzcLzM1g/
         Ag/qbmPIStDI94VlmCC0g3QTUXb34ta2lvHIKA1YcWLIdxno4IyG7gc9Vmj5/fIgOJ3t
         KMUTlDEETUp+ZjQcfeFSVPlECIRLZBVToqD8cNUoTHyPCCtTou3/Tx5iffP1PQhpMlED
         YpPXulaUA3+7Iy/laBJx4l+4WnNH5li9wsmGsR6OOUH15GPNUmbSAq+5SxeDaxP8JH7w
         sJJU1n+0++PmlhkbALTu5g2R6WCv3zAGsix8xnlzuUXGNd3wrAsZgMqAjY95+JLBM4Yq
         p3Dg==
X-Forwarded-Encrypted: i=1; AL+hErEhgKnprcD7pjdI7Il+BEW5xKtknVFJSp+PvivxQKLUIPGnOPp5MVriUDvIvTp6vTHazjfgDoK40pIUf26i1D3U@lists.infradead.org
X-Gm-Message-State: AB4q+uGjd0UbbyG6jN2NnOwmwXm3NaMKVpUb2qqG1uMAXRP2EgWV9K9L
	f0ALcLnwG99BlZGIilpzWBl5dbrKi4XpvePdQ1/peozXGuDKoCcu1s0W
X-Gm-Gg: AZFdTZdecWIods7AiBCvMdxD+SoU8dh34jpLthIPYfkCpVPv4Btnutv5Ffe4exLZQyd
	xeZzoEW3malnvVSMnMHXsdtPZd/doeC/mRd/MRsMIU4nBRiO+5S4xybWKl68lWoUu8a1TX0d+Zv
	Z5RyNAx++kFtS5VEPMTnheuxMvzgmDJIjj9q6Zn/u+Ta58XWdTy2pBdLH6CHUZe+Lzat84zomu0
	vmI9lxkPXSA5You8eRAART0JN8xyoYVGyJixoMNqVHQJJ1Rs7xjjSb96Uh3B+HGb2STwhnU66Wp
	A4fxky79RgroYLbzcW0XZbLPM3ManRg08NnHmuSnaFWtvlsjvWtdQHSIJqnyNMli/zEc4s1e3Xt
	HktXTKRRKnqK1gJ/d3avh23Pb0CFdQpZ5W+MaydVcKjmADRRuIZgIM7XF3NS12b+S0rRRJ0HgSd
	Be8Uxc786piHxF71xlw4GE13f3zb/h3C8dO9rikfQvi/RIQt0xzVYC4sV0iM38GviymcKTzB/Nu
	2MR5wGJwAnIG9LH8MpqUYCm3Ouv7MKvwAXIop5p3/XYrPGqBnWQTbZyRmLjcwXpldB406h2kqtX
	oWBr6KzTg5PrsTyoBU/SEsEvjx19MNlTVgCnwZfYU52X+hE/5qwxL//7LagzTASJgck=
X-Received: by 2002:a4a:d84e:0:b0:6e5:5dc5:14e8 with SMTP id 006d021491bc7-71ff80b15bdmr647174eaf.86.1797393844434;
        Tue, 15 Dec 2026 20:04:04 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::d500? ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3571453fac.13.2026.12.15.20.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 20:04:03 -0800 (PST)
Message-ID: <42f6417c-112a-441c-bf78-bbdd91393b90@gmail.com>
Date: Tue, 15 Dec 2026 22:04:00 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Akari Tsuyukusa <akkun11.open@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: bmasney+clk@redhat.com, conor+dt@kernel.org, devicetree@vger.kernel.org,
 jbrunet+clk@baylibre.com, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 matthias.bgg@gmail.com, miles.chen@mediatek.com, robh@kernel.org,
 sboyd@kernel.org, wenst@chromium.org
References: <20261129014745.3375923-15-akkun11.open@gmail.com>
 <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
 <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_200405_851645_B189BCF5 
X-CRM114-Status: GOOD (  11.30  )
X-Spam-Score: 1.4 (+)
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
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 12:10 PM, Akari Tsuyukusa wrote:
> Thank you very much!
> I've added your Tested-by tag to my tree for v2.
>
> Best regards,
> Akari

Thank you Akari. If you're not planning on changing this patch in your 
v2, I'd like to ask Angelo if they could take this [1] with the rest of 
the 7.5 clk changes, or as an early fix for -rc1.

The infracfg conversion it fixes is in clk-next through 
mtk-clk-for-v7.5-v2, but without this patch, every MT8173 board writes 
one entry past the clock array at boot (KASAN crashes it), and loses 
cpufreq entirely, on the A53s as well as the A72s, as in my test earlier 
in the thread [2].

(Link below for easier discovery, since I'm replying to a reply of a 
reply :p)

[1] 
https://lore.kernel.org/all/20261129014745.3375923-15-akkun11.open@gmail.com/
[2] 
https://lore.kernel.org/all/f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com/

Best regards,
Ryan Brue

