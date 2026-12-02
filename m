Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D248606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CWS2frAo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aygpsCPU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zdYagZsFLVGk9KEDCYdQmSjtwfKgPtD6ftZYDlAKeQM=; b=CWS2frAoELeHW+
	IY8sxkdMe2PH2wdWvitSPq4tHsPq8vIkij0dfLYcAbGKV1Bvp2lMxrQT83KvLHkfFCkflTXUl7PoM
	5o4PwVeo56VHOan+RmviG1khHvgWwSxEO+nb0gAwMkcgPRw2Vftwp1F7Nok9oZp+nev5HbSk0ivLB
	ymG/gh4dG4gD8S79kr8OU+bSGfEiN9Y+G3uFkh4Q1BoVAI+mUL0tcRMUTFF/fNCaY0nk/7Ki3BfDh
	qMYPFN5HEb3QcoEC83JwTA/WAZYAf3X4sNEwaGdrcLzZWiGwcy7aATfOOPmN4IGqbZ4LqkQWqe6iL
	7By9SH8uvJJXSwXKEUVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgbf-0000000ApKZ-3JYR;
	Wed, 02 Dec 2026 09:26:31 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgbc-0000000ApJb-39Fa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:26:30 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7685317f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203586; x=1796808386; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdYagZsFLVGk9KEDCYdQmSjtwfKgPtD6ftZYDlAKeQM=;
        b=aygpsCPU9tc/LArABb6ZkfBcu/lqpXkthouIF4kYhSvzpMVQlVOlcw0v1H9g3qtQkN
         zfI1S3Zcxy4vDXDu9i3Lz/NF/rs4g7+A3RTWtNS9iizfmtufRcdBaOQFi0+CKe9LG09x
         MToVpZzH1fDhrbbCbkyhNqZ98t4oygxuxxo0Au3TGglKEERrSfEnsw1FgXm9zLtIWkgc
         Sb+islDsyP9gVYe29zcRrUBTmYzjFlF3u4Jf9kvLz19Xj6DxXt1vqtD1ufSKDAwi8PdX
         MAAg3ffQRegYkmPdfVRnK2xrJq6yCzESB5Im903G4KaFDCaiozbay7rJZYG/qnM9xYZZ
         oF2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203586; x=1796808386;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdYagZsFLVGk9KEDCYdQmSjtwfKgPtD6ftZYDlAKeQM=;
        b=IUTt0zFMhd0qi8JfHneRo1qvqV5XWYoQSEIm6kMTk3B2tebwsNTvkeH5C3DD1cJd7R
         6UOZ0MAJyHeMKlrN8q2nnQQ27wbeGpwEU1dXa28s36XEoc4oWPU/QjBs0vwN11mWrO6G
         dNewcl8XZ71ORH76D3jcvEt1NzMXct5Yd/BNtF/jcG4Tf3kYX6TNr4+Foa5V0E5dq7A7
         iXJhlzQ7npOXyuRY7uPWP5rg3dwKn9OYKDBgq6XMEYoy07A+7FyoDtqVjS3YSFS1KdIg
         u7RxEya1vPjS24GtzljU42L9wSYNanlfvRCsqRf8XDkMkBT7vIDIlMGBNLgTBaJdyzZj
         NLOg==
X-Forwarded-Encrypted: i=1; AL+hErFTvKPbuAleUfMei5H1ce8P/fALRVjVncIautBTITQ4pE4U4ib9RCnvcN2sdF8rc7bpSbXD+kceyYj0Y4CG/I+w@lists.infradead.org
X-Gm-Message-State: APuU4Z+/NhK1bayI0dGUyxOr8OfkBRbozWoPV1gVQiGLAUxOWnx74V0H
	dx437kmhBMVUCHodW1EM+2BlZpKhb2TAVjqAjl+XYwm6KFjU/0sH+Toc
X-Gm-Gg: AZFdTZeaYWl5h+EVhLX8RqjI7O4kU7EraZYDoaEaAALd8biZsNM+vnPzL7ZgjK7D6JH
	jjb3aiu33+kenUn23RTbUGdyyLiQ02dBB+ScTYhhadyFNQ9kIGFRnlF242XK2AF+kwPv/l+kmGp
	kSwraki3CN5DO6e0FyG35s3fawv9rnJmAZCPkDuV1n4P/jOiAsDc5z2QKEVj50ZPPvC81JEqCa+
	7i//cfHcgTr2rWQCPna/s/KBmVSY7iiI+iUpHmtpJWTzywouV4pT0+DSUorTkOWCzgN1kHOQeUY
	FT8CCzPSU/RqUKZA4K04CVg2UHzQP94dq2ei8TrfAgyASPLE/kNPW4Q6DrboT1dvIQtxfCLbNqT
	GKsWae7r3lIRggfzKhEOX3SMXZtLmufeC9OOqTWK5Xb7Rr2v4e3txy4IIXV1NvUiRhSHTG+GkZ4
	jyejcOjqIlXUEyI9M3jiCSRioW585DslWoN3aRSoNbzftFJw1nC/dB1Yn/qWy24SOWHXmOMGGjo
	HDxgfX3X8lS/y74Imkt4JvsljPYOAV/YDyG9Ae2P7U+Eitvs+2MTQaE5Rs9eJJM8PbQzvLd/fB0
	oQ8jOm6ssCiB5dathtpPm01ImRkNTvk71AqjmnK0jAVn9vK4A8S3GVLO6XvEDjYWfpzemjnBsEc
	Q/QPvfUyl4ydlfMgW
X-Received: by 2002:a05:600c:2191:b0:4bb:7f4a:63eb with SMTP id 5b1f17b1804b1-4bb86147f3fmr685511815e9.9.1796203586271;
        Wed, 02 Dec 2026 01:26:26 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm73772536f8f.0.2026.12.02.01.26.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:26:25 -0800 (PST)
Message-ID: <9c2f7724-292e-4b55-b900-419baa8b3d3a@gmail.com>
Date: Wed, 2 Dec 2026 10:26:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 21/22] ARM: dts: BCM5301X: use gmac2 as the CPU port
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-22-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-22-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_012628_811523_C6D379F6 
X-CRM114-Status: GOOD (  15.67  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W dniu 21.11.2026 o 01:26, Rosen Penev pisze:
> Port 8 is the switch's IMP port and connects to gmac2, which is present
> on all Northstar SoCs. Several boards with a single CPU port use port 5
> (gmac0) or port 7 (gmac1) instead. Switch them to port 8 and assign the
> nvram MAC address to gmac2:
> 
> - AC87U: the MAC address is assigned to gmac0, but port 5 is disabled
>    and port 7 (gmac1) is the CPU port, so the interface that carries the
>    traffic never gets it.
> - SR400AC, Luxul, R6250 and Meraki MR26/MR32: port 5 is the CPU port.
>    R6250 had no nvram node, so add one. gmac0 got et0macaddr through the
>    SPROM fallback, which gmac2 (et2macaddr) would not.
> 
> The Meraki port 5 fixed-link only repeated the bcm-ns.dtsi default, and
> bcm-ns.dtsi already describes the port 8 fixed-link and links port 8 to
> gmac2, so drop it.
> 
> Boards that use several CPU ports, and boards whose MAC address is only
> known from the SPROM fallback (Buffalo WZR-600DHP2/WZR-1166DHP/
> WZR-1166DHP2, BCM953012ER), are left unchanged.

It's some huge mess with all those
label = "cpu";
and
status = "disabled";

We really should not have any of those. Just drop all of them.

