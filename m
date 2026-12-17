Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0590B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 02:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WyyjUd8c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFLphTEy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=; b=WyyjUd8cZAwIqZ
	kMupusuomsIF0tnlD/eEgmGC74fZGPDp7cRwCjHu91RPe/+vIQAO+dyK+yRVVcizbBx24UBlbZcTQ
	4uzHGS0hJWWxGSshItufxc+onWgtRIFW9ZZzPgNLJVyBV37WXUcM7tQk/FslsGlIIaeKpX0s7G0T7
	PHhERej1M1UTyAPqYmz81Db3Avqm0mUrJBg5dDanQHOBz85ZNFvE3glELuKz0HAON+8c0M1OqdzGq
	ckvkSBOg/bHsm+cyceTSmvRHtEQcIgCiU4qCea/m7+kneYxSYLbW4XvX6UVZ0fdZ4ca5V3zkVCwq5
	ZhIypgGF7i8HZv+EKmmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0tA-0000000FWrf-3kSW;
	Thu, 17 Dec 2026 02:06:36 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0t7-0000000FWqt-2ENp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 02:06:35 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38692f62b22so412912eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 18:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473192; x=1798077992; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
        b=DFLphTEyvaoCACtzZRt3JONvQ9erGlpagvJRQLzHrDhK6XNdWAxsJKtoOoqDiGPryN
         liODtgoiGpNUc6loiuUovQN5aYbJNWLUI6Uu0pRSgvQsatl2EIXFDyUubdhMaxLOw/mM
         8/Mb/wT90q5NTyEceWcplF7DAvzSDhoLrnfqtV5CyWWHUv8w9gSmbSjs+yw9SmxAQgZM
         U/LHEvw+FFWIFVBtztMEWz0Ah4GYuQwZZXq74L2QDqFX2JhkcNx33RnoG3xGavbDxvJ+
         D4L67T9cVUyDIIikdFdSatWgQDErZDE81WZTdE8cD1vmafP6vuRKIIBwcmJEcHtugCBs
         lNpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473192; x=1798077992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sCPLYoE3Bc4kgDGFPL/7T2Q3SXohvwBEVftrPYD3ca4=;
        b=gc8w0cRM2w/rV7t0eP431A3Xk4aSaR5DxD/h4lvFvEw2lGs3WfR6rz2n+69OLZtXLi
         OsK53FLT7a7iUJG2m7ZuyYmWaFjUU7dce5gDM3p3I8okEYJEToSmsAb/LRUpX5zHenpY
         sO7qgAyoRCAHXy+CaHo3ZoZ/Pz0J5khQ75yeT9E6+/f0DIdg9UJ8lmpXfgRxMKWJ0Trg
         tf+DUSBQUZYhsPMi/tyGNLNKNsoIpuc+7EtTCMiaahqXHwIk8i2qz8tryMvluZlIFEA4
         T65Mp9ma4Dr62kWd+NpEpJqOp30jOy2wLie6gSMMMJ6SGPRyXyFYoKMOQHGbPAy/0kuT
         cDDg==
X-Forwarded-Encrypted: i=1; AL+hErGKTGqcbNU8jO65adv+UByRfmN2NKW49iAMj26vRsse3JiopYj31gt59xDk1g9+LHY24/Efu2gT0dvhOAd+9pio@lists.infradead.org
X-Gm-Message-State: AB4q+uHGSIX6rcdUDbGuYYImPCRu5Crr2of9cgRNYivyV2p6YrjBwyQK
	vIxi9nTAxa6Kie4vCTfXJ9IZRTgRYOTwxFJP+vnWJCmVRSB2kFnBEDEM
X-Gm-Gg: AZFdTZfzlK0mFJ3TDYel6q/F8IogrvreHSTwFIMO1B9BgIVJUcvG78oSlz/N6ufEFF6
	GwAuTNnWjy6H2OvdVjfXfuhRSdpHQzE3EVnbs5mKbPD6EIeLW8pdUOPvSH7QEIACY3ooA3935tc
	Ag8xLRWyU9/VvBe11AAmc3Bq02hKTOKyqmDDFBjRNXn+BABzYI7bwcBBitIUY9pR0XYyyroq4T6
	okmqJuQsHjW2X8b6wp8MdYt/BKtipIDvM5QDfdLRES0aQdqDXJVPHUQRDUXQoqXWaWL+7W5QY44
	LT5sxCyV5uwA6d+i3uTwZoMo9b+7L8NyO/rAr84HLJb2rhuMrVVec4Z/WIZX5/lb+kGkRj5Js5+
	UOJn/2s59Rt6GzLwRgGjk59CzTJB3ESWWlR73NdRGl0eq4jQ1vyx+svDXYIZsbY+OL3h1xSLmh1
	jFPIYH+h0UMTrhsmwrHFwHpiyTSRNNHI1nVYtnfSz7IqW4LUpt+U6/IWfEJSFCYXARsmv3mLK+x
	s3v7rp03ttKFhleWSBlnrsw3bIUPuwIdQT46EBKJ/AgpLBgd+QeHXbbTZ6cwAp/fU37cvdJd6dE
	9Z3SPixz9VdXEXEz6qJagQLkSmx0LYvAEqFIkE9ZhNwM/fDWFBZsaAT2qIZLVlUKiWqLz9Zd4xT
	ajMph9z/QBy8wHR1XXUnQ
X-Received: by 2002:a05:7300:4347:b0:386:8d2:929b with SMTP id 5a478bee46e88-38a72620864mr291733eec.23.1797473191935;
        Wed, 16 Dec 2026 18:06:31 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm15762476eec.12.2026.12.16.18.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:06:30 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Thu, 17 Dec 2026 02:06:06 +0000
Message-ID: <20261217020610.2225085-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216-scotch-richness-b5003fe6564e@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com> <20261216135757.2179563-2-weihong.guan@gmail.com> <20261216-scotch-richness-b5003fe6564e@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_180633_569166_557B4D19 
X-CRM114-Status: GOOD (  10.31  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 06:44:43PM +0000, Conor Dooley wrote:
> Compatibles should be for the company, not the brand.
> Company appears to be called "Gedu Information Technology (Shanghai)"
> not GEDU Tech.
> We typically use the website url for compatibles in these kinds of
> situations, so this would become "nanoland,.*"

Thanks, that makes sense. The website is nanocode.cn, so I take it you
mean "nanocode,.*"? Then v2 would have:

  "^nanocode,.*":
    description: <registered English name> (YourLand)

with the company's exact registered name, which I'm checking with them.
2/4 and 4/4 change accordingly: "nanocode,codebook" as the board
compatible and rk3588-nanocode-codebook.dts; the model string stays
"YourLand CodeBook", as that is the product's name.

I'll wait for the rest of the review before sending v2.

Thanks,
Weihong

