Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A54606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XHDJtZzk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1Pc7h91
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Subject:Cc:To:
	From:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=; b=XHDJtZzkW+CifCDnXXANeU3mRW
	yrLGcY9etRcbgFu0qwhf69HsJxDmjifp/gFQNFT7CZ8vrc2coofdb9lAt0dUdQyXtV/icY744EIDq
	co34C37reQLKLsg64hIUkGj/GimTK/tcHed+NGhBx83DUtCeBgEthGbMyV9BBW64JJ5I8wWs6uo2R
	IuLVjp8/f3W86P2PDmsxkkzob9mui/3FQ2OTIk1aZk7kQOt/8+416RYX9aVPirR+YsqkMQJ1X4YGw
	I9IA1gzTO8bg63ol5Dhetknlns3Cvivfmlnv/d3kQYhUOC2Ut/5pqtaO/BvtrTUpJ3qd3b3Nuzkvp
	3psfMVrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNvu-00000004NjT-32nh;
	Mon, 07 Dec 2026 01:54:26 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNvr-00000004NiX-2iTU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:54:25 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1521401f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796608461; x=1797213261; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:subject:cc:to:from:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=;
        b=F1Pc7h91PRlC61uDDJ7z++NrH9FOWRpCRrCotM7Y5nSggtzYv0k18F3T2r2vJRGjjn
         nrvnkOiS8Z4iiqfhjI2/NRcAU3Doj8yrxryev86N97dEuOBe+hc/ri2xdSkElStxh7tQ
         6FQMRgDxY1xx8G8UdIIRcgrl9pRJHMSsiLt9m//sTvJ5ilaXeLjubSnFxEe+Q7/yx3Fc
         GrbWdhF/zjWdbGEu3QTgkqdhKivpbrerbKsNPbocRWTfECczZ+TS9Gvf5nYG5/O3KE1D
         YThBBP7Z1+hShuSq9dYm/v2u4LJiChwdVdATBWcy9zJUhE+Q6gbjJnDTKbjt05/b410i
         5e1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608461; x=1797213261;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:subject:cc:to:from:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sn9k9nl/3eHRVQEK/oZZhh8kNZ7EMGzrCSlAF8EQToA=;
        b=zYR3S2n/nx8WWo/lw20PMbjcTbGC0eLZvgolP5ug94UaE543Bx5EXjZiyoMSWZjyWs
         jDg+s4ty4Yy7dlj1hXaKI7Tj8/xwnUm9YkDAMilINI30j0zahdCKv+xtzpNz7TGww3Em
         9qqU1BzxIA6HP1uoNQqUU0Ghc4qDIyaOVnSC9w0txv36AXiseS/lxu0m8j+SxmKVe5YM
         NqrLQdK0O24uwDlpD3S6DIMLz8jSP5e0iv6lVkuoal/gBDm6Ddsc7OcXv8n2pkg5np1B
         HndQM/OLCgvWcCJgAHnbW1nTkOsMWnKAJGOYO/ewDYTo3yqxcALIVIy63D7Vnd2wn6Tz
         Nqzw==
X-Forwarded-Encrypted: i=1; AL+hErHiB1W13WLT/Ms5nZ9UlGCiA3uAo+HklK9azdqE5tj8zN4YWJzc3dyA7envgrVxd/3p4jjGdo+MGZawT6rstX62@lists.infradead.org
X-Gm-Message-State: APuU4Z9g0GYXPzcY20fcMggBWnPlbp+gdHVZyPlqx5e7tws5hrstVmHZ
	VLnmkKxsSalT+FF8YSpbHjh1PMS8O5MJB/XvZpimPDeCigVyt4PSDzx0/JTuJtcK
X-Gm-Gg: AZFdTZcv06MFeJgOK7TsO6phZDZxGUPuq7s4CvPl4LrWggwL3BGlGhi8DCS25/YarkD
	0EyBWWrW//kCkp3tO9FWzt4R080gQ8+mnKzqhooiRHLFrt8HwOzVNvbuETAx4GqF8lQVVyRjbPp
	kxU3301NQdhjoSKgA10Bpqq7PfpyG6tSF67oxoeWvh8xcphF8xgjOYrCQzc7VIwBLpFRAp3dsUF
	hfE13TOmE/t0OJLSG0t7BONoXcJ2UZFcTbbrclwrKaIrrjQDrzYgcgC9BSaHIdJx6nCCSUFDn5h
	8aW0eEjfTSV560dwh/NwMIWho3+H4Q1TCEvxM0C5O+fzgLSgS75g4o2RQUrvrZMdKy3/m1Fceoa
	PFQkg52NrUDzRBOOUqkPXnCYJ0St4VyD2Hcs6wugUKfzd0UsaaRDtl/ya/jCoVCSuc7D+HRMWb5
	hTasuKOzwhU8agwZKutzHgHyktRVcAuFvnkymz/Q3kRE3ekcki5ayWBXqFawgiFzxtRyr0ybtO4
	46IDs6KmEC66OaS5RFKq/UfZEPIy7FfwRPApfnvBFkzWe9G2WL7s3SAss6T5XQeKwU7V/ShTYbX
	Nr7lOUFgxHExlzoxDYPGHh3YOX6gT8eFyEEKk7RV1Y9BHrU64RnoLvxhHljvgGR1q9bUYZ4mpZk
	RYrqP94RqFAHgiLE=
X-Received: by 2002:a05:600c:c104:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bbeb8f592emr145052125e9.30.1796608460566;
        Sun, 06 Dec 2026 17:54:20 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm251505245e9.11.2026.12.06.17.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:54:20 -0800 (PST)
Message-ID: <6b1611cc.444c8bd2.3cfe43.745e@mx.google.com>
X-Google-Original-Message-ID: <axYRyHTeNbkWrDgZ@Ansuel-XPS.>
Date: Mon, 7 Dec 2026 02:54:16 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Qingfang Deng <dqfext@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Daniel Golle <daniel@makrotopia.org>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v7 7/7] net: phy: mediatek: add calibration
 logic for AN7583
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
 <20261207013537.329845-8-ansuelsmth@gmail.com>
 <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175423_707798_96BBBAB0 
X-CRM114-Status: GOOD (  18.82  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:51:03AM +0800, Qingfang Deng wrote:
> On Mon, Dec 7, 2026 at 9:36 AM Christian Marangi <ansuelsmth@gmail.com> wrote:
> >
> > Similar to Airoha AN7581 Switch PHY also the Airoha AN7583 SoC
> > requires dedicated calibration and tuneup to make EEE correctly work.
> >
> > Airoha AN7583 differ from AN7581 by having a dedicated table for
> > calibration and additional EEE logic tuneup.
> >
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/net/phy/mediatek/airoha-ge-soc.c | 231 ++++++++++++++++++++++-
> >  drivers/net/phy/mediatek/mtk.h           |   1 +
> >  2 files changed, 229 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/mediatek/airoha-ge-soc.c
> > index 86d675cf80bd..e50eb2957a17 100644
> > --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> > +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> > @@ -160,6 +160,106 @@ static u8 an7581_zcal_to_r45ohm[64] = {
> >          52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30,  28,  27,  25
> >  };
> >
> > +/*
> > + * 2 chip revision
> > + * TXMR or discrete
> > + * 2 MDI type
> > + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> > + * 4 PHY
> > + */
> > +static int an7583_tx_amp_compensation_tbl[TRANSFORMER_TYPE_MAX][MDI_TYPE_MAX][CALIB_CONST_TYPE_MAX][4] = {
> 
> Nit: You can constify all the arrays, if they are not modified at runtime.
> 

Totally but that adds up to the extra long define ahahah...

-- 
	Ansuel

