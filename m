Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4CB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUUiIqxN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcniDKUd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=; b=OUUiIqxNd1b2PP
	K7QMnyTqBWEB8+WQ6WdBosoUZhvKS6sEFQa3l8bM2sqI/adUGkYIeiyEIkow7snrKnxonop1O1T4a
	/6XmHwu7kp+XbJyuG+wGkDK19qlVp8Xm4Ao4P8MsCgZmKPjc0vFNwjm+1qTsL4saqXUI83smlGRz7
	1i5HlHJs4oh9i3KAxGZgnimCixVi13QS0hGzyA6bZF5KkxU9Y8FA/NivVqr9WY5rwcSmAJkoUQMe4
	P1ECkireGGQTWvjHtmsIj0IYoezlRYjlNSuB2aBRoTqSVQDZYYLgy0jAKDWEHlRCMkvBVM7XUHqcD
	xKCX7R6nlwe5ni4pZRlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLPt-00000009h7H-3DgF;
	Tue, 15 Dec 2026 05:49:37 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLPs-00000009h6q-0MO6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:49:37 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f0481b35c9so2692025ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 21:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313775; x=1797918575; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
        b=wcniDKUdMq7lSFJJi27OIPpOMlOmh51aYLxo869m/9mZGGhmST6XF66qvbtT0C3X8j
         b5ygURzFTPzR26MqKNKLfldV5lgIWD1rVZvtNuIT0pA1iYLvFccCENUvqUspvqwdjVaP
         UkkX+NWhps7nb+NXYfCoM+/C8P7pEmH4FLlys1b65MwYN2A2UVToeAhTymWUOyzPmfCr
         OcLZD+9IaW8MZUF9fN12RMarxLUufbir3Vqs7Bkh6z4iVzLjBekO0piW6mvqOGKof+jj
         qprUWK4PSZj9YEz0rsWHZfmVvbOG5Q5cioP4MWqd1USpkG+ECFq4SZjXWEyd5M8sAk8I
         abxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313775; x=1797918575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
        b=CsjTSvDjdrVRXyOCebHXy8Izqu0uDxaOxyQqlvjW0Ncr2ytd5kYmunRZfflct/JMjR
         DSwBso7Yo1iU62xaMhxRp3WWsqfx2yofUdopl5+WIqBuGRUFRxYmy7W+hj+5CSTjryny
         WiVmuiTuGzrUNpMoCht7q9cqT8/ZcCtA0QnnAPro0nQ9ThSpf6xb2BEUYALZjvGZiJJr
         F2N/PEUaIpHSHsjDTAyidYbWEq32HhZNxtbJEuvxB+WNSNFhNkkBKtjzv2aCPa880+XZ
         cDJFxypsbk7EtvtLM6tGz7Evy6krePDbn+6d80m8yJqCstAoQZTIGRVKMdm5moIppawl
         pTJg==
X-Forwarded-Encrypted: i=1; AL+hErHRD0CElGxHfVvJB4fPdCUBp3T0o9rpIN9HZidFMrQkKtnpo4kxYLjEMD4aX03ktVSkkz/IBI5iGTCM6jSx7Xg/@lists.infradead.org
X-Gm-Message-State: AB4q+uGYqlNh6yA01nt3tww8i7y0xCxi5elRCcWY8vpHuRbFFWcONjnV
	rlr84QnlKyMZmIROzXKU6A4Ka71pUftKKsWom1/sauthAqevmJToZ710
X-Gm-Gg: AZFdTZdkMMZoaUOWrnN0KSb1WXyssCChRyT5hbfXCft86AO0IgdznBO0/SrbRXQCfn6
	XKkF83Ju8xWWvu4C/hb4gEs+4rPHDoSEsyLzDORBiNrUHts74XRNHcqAMMPGkVsZ0gxrCQAPgNj
	0keSyO5nqGRPvsjGJgudFrgkgneJkQ0Y3w85A6HoSYcUzPVOwzj3Uf8o/NhIFhxV6w5xQijRf+w
	873k0O0AhPsmcBYmeZOVJBSWN3UCS+L7CMhqOsRefDDN5US/8+Lwi5dy2mhmnmGjdt5MWx8ql0w
	ewjaUCznLsDf84tbI6bxj1ZLk2NqMXZB4rI/H0ry2yrGTKhVP71eViFs7TsVPZ+7KxFvPdvzL6i
	hCihxjadE7bLNEv1Ap/BzQKw6wK1U1NktG/qurjAsnNQ2f0C+k3O0g3ofk4ifktJQOA5dww07DY
	4XoTdTf2D45lARb59AEBFRS5eTrdg9AlyZ1utDwNekmzs+ufTazep2kHvzAeK8wPErk+2FjXbnX
	hzjZFQJZ0WfqxChGd/z7ICvZm900htEwDVqUeOiVrPq7embnF4uLpSl6UqWATpMpZVrcWo4nqLY
	7JI7x3dVDTUvzI7asbWb5fotIqAmkw7dAgDytbtB3JDYy5uncyETunw5KPc7dt4Mgp3uykC9qR0
	qKP9z00JdR4G41Wa7/yJdXvGOrZgKgSQ=
X-Received: by 2002:a17:903:2b04:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f5047b977dmr7823435ad.64.1797313774836;
        Mon, 14 Dec 2026 21:49:34 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ce8f6esm6623755ad.68.2026.12.14.21.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:49:34 -0800 (PST)
Message-ID: <3b4d3edb-c57f-4ac0-a4ca-76e163b05fbe@gmail.com>
Date: Tue, 15 Dec 2026 13:49:29 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] arm64: dts: nuvoton: ma35d1: Drop HXT clock output
 name
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_214936_132229_1C18F0CD 
X-CRM114-Status: GOOD (  14.34  )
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
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> The clock-output-names property is not useful since there is only one
> output clock, and the naming of that clock would already be clock-hxt
> after the node name if we were not providing that property (so very
> similar). Just drop it.
>
> Clean this name so that both HXT and LXT are defined in a similar
> fashion (since from a description point of view they are identical).
>
> Another solution could have been to rename it "hxt", which would have
> been more aligned with the other clock names. Sashiko complained that
> this could break DT compatibility with an -EEXIST error because of
> the colliding names.
>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 1 -
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 1 -
>   2 files changed, 2 deletions(-)

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang


