Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABED8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 21:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IBnqP1y9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVSk1Br+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=; b=IBnqP1y9f0E74t
	sWft3nHMW/iXOQ1tJ5s1yUshO8roWeXYUKiQDH71ffVx7sAiv3fQAG2pUc/1jBetmR0suAzkJncxe
	HnKrzgb5LR0omw4f2YnSOWPGdBFJH96AV4YLrUFycBx/SRq3m0EnC7E+7wqcmNRGwXxtvnm3rOZtn
	pC/ODSwPOR4DTQq+alqpq6f3qlu7YEZV69LPynQW+EMwV6Rjm9H/NFm8afUSIVCb2Q8E0gFZzfqdH
	FLU4pNo80xvydBXNRZvA1rZoGP65e/URhCJ7VzjA+RV5O1ThM8/5u35XdFlIJBKpqttD1vwaHEbFv
	oJm6taff/7aS61pts/NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVWC-00000009TyE-2dqg;
	Tue, 01 Dec 2026 21:36:08 +0000
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVW8-00000009Txt-2nwv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 21:36:07 +0000
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-4d37b7b345cso2085024fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 13:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160963; x=1796765763; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
        b=JVSk1Br+Bt5apsyY01oU2fiCnRu3QtgADMcbqci7CsY1+Qcr8jlKz0rwnhV2BiAJ7v
         jzwZLtc7HFuXuzl8XKDV7sXrkcFnW+LTpT0O3Yl8lu5Qj0SDJZ5GDBMa5b/rljgWFACN
         zV8XkSUrsVY89pbB+/itiebESyjL6zPPcQ8qiDHVcyAsdLZN8ZdhrGmJAD3ZaUGpkDtY
         ob6L46l5pgFz+PwZu/oG/5zmPCaFDGzjNcs6PjJz55ejchNCt7+UxMIwoK3cO5aSIyqQ
         eK8bFNOQgjClP5J+lt2Q0GNJ7uM+biOZLNruDR9wCqqao3EfIAXuLzJf0RsKLqnBKMuG
         LHBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160963; x=1796765763;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
        b=WuJZEGoDgYrqMtB0HnIgNW/ukblYxdeH7RBygY54+DzNsumfuqNk1KWyUxp53/RQtM
         UhCpJUsul+GlvYkWwyZpEsK3rE4YIwtlzrwH41YUq4RxPiQbi9+pQh96q3yzvQHYmb1/
         hKHMw44H/8sGZzLVY6aSj5IX0QChhPW1mXPPaCT8ZFpQgRuylyw5BOCNZ/Hn9YVMqQTB
         Gj+KUHjmSoBN29bjB+LVqIP0Vi9eOX2wVptx5mk0h5jHvec8KpxrFmEJVW311DGQiPkk
         5vDuLMUchU1/Ed5OtTw1Xzr7auA5BmN19fn63/D375ocAWIxb4rfiC4moLHbueoqL8/7
         Z0iw==
X-Forwarded-Encrypted: i=1; AL+hErGZVaODN5JIDoFHIPciLM4oEqIVbQgKtwye5x5UoxExYZWnevQw7kjwA13SlJEH4nZBXtFrFVwo6C1o03/xIdmd@lists.infradead.org
X-Gm-Message-State: APuU4Z+X1A3w6ESqJIiRIH/zCmg88EhQE+38JalVdivlWB5aUctQ6/3j
	gG4Ipl37kMiWsoQyQgZmAy+DtLeRmzHC5KgovKRr+zLYiIwy2e/X+Zeq
X-Gm-Gg: AZFdTZcR4Od58nuVRz1eFetqhtqBWyoWtu3zaiMnw0N3dA0YoYS5CtQzmN9ZvYZJNql
	/8+/ImJgpNh9kUx7iPoN18D2/8ayJw33O3Hkp9Ho/+zyCRnvTa0yBp55olrJ+YF9j4k/A6B5BC5
	XaeNAwoV13j0nm1KpPVIIEoHiHhY8Gxg+T6MCpuFCxFXZ1BFERqPm2Ypk+4LQe5OcxChm9FRuVC
	FXyrZsTHt/Q20gd4tVMHKhw5oDSZbHb9f+OoMoADoZwET3Md1UddPggTZTmzJpP3qCr/jYfT0sG
	IPCeAeXDaoGkOqHVRM2dYlr9SvLqWoiWNiP5sqUaIvpRuTiboKJPH0zmb95G6WCSz2AZoB4LODn
	fp8fgS4KojVfX0x8Dwe5rYlNgO5paU1lmjC4SdacHImQqk8ZxhmaXRjHJCOwEaMUc4xNFTAvRch
	+cSKWgiQOuupHaXnSi0MhjkIfM3Ho5/2ZyHSVuQ3c4p6c7mHc/4UDwcB/E5ZBs+XtfCAtZ8WObn
	Xl93uNMr8RdmWiuB46f6JayO+3q2AqHt8Oc32eGwDTvTkEAgggcPNDsMXRKlz1lSpzQlpiGOPlj
	m52Ua2g+47FJ04YMmDSAXi3Cq3mHoCyFdg8i5a260yKVv3e4NdiwegTV0VaZP+ETKY9N6BGkXRe
	wqo91
X-Received: by 2002:a05:6870:6784:b0:491:8db3:58bf with SMTP id 586e51a60fabf-4bc7d669954mr33297800fac.8.1796160963025;
        Tue, 01 Dec 2026 13:36:03 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5edc52aasm35468258fac.4.2026.12.01.13.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:36:02 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
Date: Tue,  1 Dec 2026 16:35:59 -0500
Message-ID: <20261201-a733-dt-v6-09-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-5@gmail.com> <1jik1ild9n.fsf@starbuckisacylon.baylibre.com> <4c9ea902-24fd-4065-82b7-41d6df43b082@arm.com> <20261127-a733-dt-v6-04-reply@gmail.com> <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_133605_655955_D2C2EFD1 
X-CRM114-Status: UNSURE (   8.14  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> While you are at it, can you also adjust the LPDDR5 VDD2L voltage
> range, to match what we discussed on the A7S board?
> So ELDO1 should range from 0.87V to 1.12V, to accommodate the possible
> LPDDR5 VDD2L range.

Yes, v7 sets the A7A ELDO1 (vdd2l) range to 0.87 V - 1.12 V in 5/5,
matching the A7S.

Enzo

