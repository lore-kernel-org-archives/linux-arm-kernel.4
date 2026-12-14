Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742F2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=af4wmral;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7N9tGqt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=; b=af4wmralU9ohL4
	6MOy8gwL/LXkTM+p898Z/XPXpFPTviCvNQ8YpGMHAn5+1632p/I4cx50dVUrB5DEd7WdqpDivG/x4
	D6ajhlnXv/iulVDLApXdOzem+AkqHasxu2Ic0q2/wUxEW+R68mnOviibs4hq/qt2AG+H+sk/tYN2Q
	IoB/M2kx86h3vGQ28PO1uB39SMs6qmd00rahTBvA2kblYz7Vypi60C6RctU6RGCaFU1TkgvWz2QR3
	QH1ipp7TBngRgZEoXbprro5+giSoUyWSheuMYkalQwzgpjYhOPjOGhwbytHC9Fvji3pYaQeLZKpLh
	/Z6fBfs/YJYS6N/2qzDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWV-00000005zRI-3K6E;
	Mon, 14 Dec 2026 02:10:44 +0000
Received: from mail-oi1-x22e.google.com ([2607:f8b0:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWI-00000005zKE-1ceb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:31 +0000
Received: by mail-oi1-x22e.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so1728320b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214229; x=1797819029; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=y7N9tGqtHFA0FfYKJekiLEFSK0s6Q1W9mAP72dC9LqD2+zKq3DNuqfHPs4zFAhehN5
         tiLnv9K1ncT9P8eigDA2E4dIVqrIUScUfpfSRmGiDE8gbupQhZ5lQLFAGaMCbnw02Z/m
         D8doyCC8PDbe36k6uo6PPZcL/de1QMLVBMwFsnw4MZq4CsmAv6zcDddQoBBpx7woW+an
         YxOyPOi/w6BID1FV/EoJpKg8mHwJ5v4kI8NcN8b9tb+/mWIILXfW6h4xlsLaPDQW16hU
         15TzYE+GS7A+e0rX+TCfYLYlfMp7UmgaoE0kEf2IIP9Pf0Cm3nR4kRRJPL2HKezQYtoO
         eKwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214229; x=1797819029;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=M8l166XobmXRgHIs5gY5HOfpwO4qQhcH8Hae3ljwHLomAqTDX+FX2su9ECSyVNCO4D
         zH+PDo/YuRNGuPjixJwOCtHP3Ln59EvnrFs001UZxDyL5CI7LER3XcrUy4zTb+I7Nfyb
         bMVCOIikM52yab8Z1dECcLWC2tTWam1LxwqLZzxkWnRLZePV7oXRTH0oC6lL+XbbVd2v
         ebrsSHVB01Csbxq4f2prplIJXSLT9cGpbEGI928ZJ+eK3f+tKUS+zivSQIXca+tZpxQx
         mNAOmMVQ6aEPDGPiypSn6OB7a3MZYaPHHSzX8B8uUad3wbSn/RvFpThtQKO2Vpf+5gtr
         gkoA==
X-Forwarded-Encrypted: i=1; AL+hErGN2Sn4uPDvJ+jRrN4saFcLzll2v7lCvg1+8DdORs1yEv/ZbWCHTCKoWhaEtoeZJZ9th8pu2F7T3i1Ed++ymEJy@lists.infradead.org
X-Gm-Message-State: APuU4Z+bzzpsPkQSSMRR+CU8Q3MSIvNBsplLVZZ2nSKaP2DPQwERw751
	7iIC+VetzdClciHpwdn99Rk4S09v6HB+Ps/Es5jlp2JErruglRLoFi2k
X-Gm-Gg: AZFdTZeOc9hjLyRxXZy7+pxZxY72xQZ8hzpjvSAa/5f4T/GtjScikWF3TrAlH2puMQt
	JK4qAPF2CHEuNZ7dxS+Q3GsH/OZWIF+PCCIBr3CpuOYdWb0BvH+0NYUInV8PjfhaG3U6WY0raRa
	M3YTC2+5jgHLzbCnGdHA1bNnJizEfsqxwoIvtGrlHJeOnbJ9b7SHvNkKYQt+JjO83fKhtgw0EuG
	3msFXTHJp7hkQrzK4EJrAhtLcQ7oM1WwaTnA4GrPbDQALZL43sDoReSJLX4Ea+cn0NPdpRIe6bg
	nveLGaWwcACOoNzL3Ixp/6DNEwWkxHPIBXXy1QRgcEPFfGZWFoMg/q9komNUfS6XL7l36LaPqOY
	0IpRFCcQP1akVqGXv4/wCNJ2LnvGTw7Cu3YQ76fxiZFwQYl6xwJS2dPWAmh+kJq/WeoITZ70iCb
	rqX7PGMORemkLNlISkvR4ch6zBBdLH6ak+3gpgaXsHzhv182pCkh71nHk2970+dHJS5Aq0ca1Y/
	GnYNgJrfJjEBd5uKkBZIf9QG6NNS40+iBLkpSK/dFlThLassAKtUl+KMfs4z/odejd/7A8TGdYr
	9fbAGODBqjHMSx8AoGd/hqEdWDjqI08bC7MwhIOVPCTqjhuyaC8F0CBi1VlLr1qFs7T2Tb1aC8L
	EgOUM8OBkkCxPD2/++Mqb7mlsUq/dEw==
X-Received: by 2002:a05:6808:1b0a:b0:57f:b073:2402 with SMTP id 5614622812f47-57fe9b3ab40mr6795428b6e.39.1797214229356;
        Sun, 13 Dec 2026 18:10:29 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm5119185b6e.1.2026.12.13.18.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:28 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: michael.reeves077@gmail.com
Cc: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	Hector Martin <marcan@marcan.st>
Subject: Re: [PATCH v6 0/8] Add support for Apple Silicon DockChannel internal keyboards
Date: Sun, 13 Dec 2026 21:10:26 -0500
Message-ID: <20261214021026.2367622-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181030_635941_3369A952 
X-CRM114-Status: UNSURE (   6.48  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/8] dt-bindings: mailbox: apple: Add DockChannel mailbox
      commit: 94bee69ee6d4
[4/8] mailbox: apple: Add DockChannel FIFO controller
      commit: e50337da92a2

Best regards,
Jassi

