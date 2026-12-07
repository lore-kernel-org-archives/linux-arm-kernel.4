Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97920606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bzvjWNGh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxoKAG53
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=; b=bzvjWNGhh5usbt
	fQNGhumIM9Ln5XdOe01bjgZp+HNilCjKytPvHCaJB0U8jq5REfrhB6za8+5MJdQ6la8fSSTJnjzMm
	Zzxm9LiD27iP58GUbdoKAfg6CQcC+yVTYs8RupR/rt2B/83Ay0MYjEW+5s9f6McooNxOh8Ea+Oggq
	T1EKoBUQcbVTNyVtVcsaIyowWvpcBoH2wHKHf227B1YW0E1uiqVTY1I956Dm3pvRIxqvPZI7Fa80G
	AZDxMj3x0fYH8fINoEJhXtKZ+Y/uE2PhRB04csPsZOy3PBKKKaeLKT9bY/AmmOz43m6h7608fHWRN
	j3vMIrtakbyNeykdWZgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagjJ-00000007YnJ-2Njt;
	Mon, 07 Dec 2026 21:58:41 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagj7-00000007YjK-3IwC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:58:37 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2682553f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680708; x=1797285508; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
        b=IxoKAG53wkM9h/QzHo9Qy7vZiVxb9RjHIzBFFcqMyivMRV+t+wN95d5xHzX36Eud92
         RwEBDhDHG0gbHJL20Six/tHYdDA6pTrbsVETYLySlLhtVEbtC4HhmT7u/eQdSQV2MOQp
         LvVl94YiM0MxA/SX6IJiZZ5jeK3yet1iLXu0+gc+bYaDetoUbvWN3iGcjCb8Nawczsd0
         Of5iHnPl9bObteyYvgWGBbd/oFOYpXj0JWKeXT3DcTU+HuP7m9ZGDDiowNV23sTd0Aut
         lTlHjkee9W0NRrNTiDNWTxS8U3jKD95nUU9hqzdUPQrBcL/EUeszspcUtS1C/CLrqua6
         tUAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680708; x=1797285508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
        b=KByoKbzqw82y6FVo4nHPsFr29vCRYcP3WvAIgynnGXll0n52cJZThhUp08XGlGlr5+
         gv98C9REhnRfP72ATr2wU7eF0r7NL4U15adcXHyMZr0qmF6+dYsGsEuyp+lKKaYFrIkC
         jUh2cTn4TtK+1xPk2nqXVPajbqdetwoxcGCkDlrbO3W9V1lwEmw5DKPysBgthv0HDR6y
         DaTBu+tmQhuGVVHp/L2B8SM2J1nU58KGHFUARbjdgGIiv/gXPIEW1BWgTHQwUBk+wb6m
         5EsOfOE354xu/taaN9TYk4RJcOdz+LvBs3VVX75iBYjkSWrxe/ILTke+TjdUolMZuAIJ
         41Dg==
X-Forwarded-Encrypted: i=1; AL+hErH+FefZ6lC7lkQVX9x8X+BiWTqcKoJSsxQRfTdppYBnj6YsgeuD0ASYzahFQYrNhVVyILaq80LCWlfMOcZnjMES@lists.infradead.org
X-Gm-Message-State: AB4q+uGimsgnxRcTgfCO8014wYgRikcYp/C+qyiS9UhmfL/tteUl04bN
	MdrFvKT01WGWawDLEFFyuDVOd2nprv78OBQi2XZFTAmm5fx4VgXYxSKw
X-Gm-Gg: AZFdTZd/dZXknjIp56NIAhX61O7YwyzdIsRqKqfNSCE2d2ks8Wtco+I5YJB6dTbAr8m
	NWhQfWFPap2zf3wjXeQCS+oojtLH8g1LiqF/4gATSm6Vo4V/G0iGC38kvQvPhixylLnRTQBkwvJ
	UxMp37PwqhbKkGZA5R0uO2Ya6C5la88ozdHB9Rt336J/60bSb1sIH1xs4JdQnvwmMinpis5WXpF
	qJVEmCpu5R+7GPlPoNqmr5ozVCf+dc/CZ7SUeDkbaKmW3q8/7xBKi4iA0ijnZ8TiEPngyTdO8jq
	YoXz5ZhEpMrbQMQFKs0AR9NzFF25B6EvNkCHcbnKgRbZpLxfTBzPljFoKWks4BmIBM9UWDzMd6D
	NBXOL7C+nr2tLpkBJ5QJ8QhXhraIDiUe/20Ong1nB5Onjj3vWSNF2GpOKvqIuAZexMd2Y3hoJ+w
	bwvFi8lBgwOFLcUMK3hy4AAiJ6DNtMvD+Lkv99+2e59yzHJRAjaqgMzFUNHf0oK88UkijAMmYZo
	ni1vR4MDAKyWbtIb3mG+D+LbYgPVYK+KcSwBVMftuGquk/62bDsxWViawcfRLrKR5VKMTRew9xL
	h1yCtbLaQIAzMtGFfQjt+Rgm9A==
X-Received: by 2002:a05:6000:4541:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4d1ec44a416mr16953848f8f.48.1796680707804;
        Mon, 07 Dec 2026 13:58:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm25803014f8f.55.2026.12.07.13.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:58:27 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Mon,  7 Dec 2026 22:58:22 +0100
Message-ID: <20261207215823.61045-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-sagging-clarify-6be52e1684f7@spud>
References: <20261206193516.136771-1-wafgo01@gmail.com> <20261206193516.136771-2-wafgo01@gmail.com> <20261207-sagging-clarify-6be52e1684f7@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135829_845131_8146DA33 
X-CRM114-Status: GOOD (  14.88  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Conor,

On Mon, Dec 07, 2026 at 08:20:25PM +0000, Conor Dooley wrote:
> Not too keen on the familial compatible here, without any soc-specific
> ones because it seems like they have different features depending on
> device? At least, that's the only logic explanation I can come up with
> for why the number of interrupts varies.

My wording was bad. BCM47622 is a real SoC, and BCM6755 is a variant of
it with the same block (the Broadcom SDK builds the RT-AX56U as a 947622
board). The number of interrupts does not vary, minItems: 2 was only
because the driver uses two. v3 makes all 6 required.

> These descriptions are odd. Why are the inputs to this device named
> after the output port for the controller? Why are they not named after
> their functions, like I assume WoL is?

They have no fixed function. SYSTEMPORT has an internal interrupt router
and software selects which DMA events go to which INTRL2 output. Only
WoL is fixed. In v3 I describe them as "interrupt router output N" and
keep the intrl2-N names. Is this OK for you?

Thanks,
Wadim

