Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AD3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nph5QVkz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHAln55t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=; b=nph5QVkzaQsXM9
	AbL1ZA8Qd2+UXKVzvVAW94fx8roKyrE1WnRi2xa02xtTZ3jJ+p1WeyT73kEbkrHmW01LPy/EU0DhN
	h7xMxcKG3kld7Eu5tudu+9lqtLzJwvwDuq9QPpAHahjwdg4ep68hsHK/0SMtEUyayQTloHEXCdRma
	T0zJ0bwSncVnulukWhpbhADQMLC5fhl85e1znURYMyeYl/lluos2tHnqoROJjaZNfJrr6LeTUTFFI
	902r9w1kb7uv2g8nOgzt6quNO078lfIngXCr4nqtG8LaZNQ4ZAax/SLePtV18XpV2DrjQWAzKk72j
	/xNvliPD931Ff8U8MJfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUHv-0000000AzoX-1tvk;
	Tue, 15 Dec 2026 15:17:59 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUHQ-0000000Aza0-1imq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:17:29 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso8105405e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347846; x=1797952646; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=AHAln55tLi+wPiJ+D/XbWBtctiQpjWpyDe7M50Louw0A1RtcBjt0bqIe0LtYZb8yRR
         Eqi0J9SAkfhcNIxdoCcVHE2K825RNxU2IEUM8/Y6PwDprWxhYS8ROgAvXOgE26NXHs/c
         o/O+R/+0IkOQCVqy75WXMDOAEdQBymAP+MtbYB4aLZjRGawx7KBdFEcOyzF/uoMqKMuI
         SKfD7yJkXSFaYSrSrj8UpXnysQSHVN1ePGxQz3+NmWBpGdLBIisqBK0rwUObAm07Yx6w
         vDs0Ffib4CUsG7Jq75uiTHtpdzjb3A1oubL1AldNdQyubPoKGSdBeEOXCZhW1XfkmlPs
         lvvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347846; x=1797952646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=f3SQPw/2cX/RH6U6fvaiP4Ssy05uhDz5RgWSRYwQhqER5EN++WXc/7HXQ1AQFFFd8m
         CMO0wW+fUPyqUq6XFD457KSj2ArBOuXp0FiCCye0w2TX9wv+jaXijVL+fgSO2xvyj14t
         O4qphfAZ5EUwXxwPID4EiQG0m4chh7PzAGON++RZW2resJ5qbi64mJRv35BKx5s/4d19
         OxfPuk0jWF13TmLWelei8yXLbvsg3nHlh4+WeQjiriopFWfBpVoDXKIlewXIETCAQ0X5
         d2ptCMuHIAg8CqBAUtcTyCGEkmXMbhhjuugdEYONJ9ZOqk0JeA6sUSk+8me+ZTm414+b
         u8sg==
X-Forwarded-Encrypted: i=1; AL+hErEyIMcq73QbzVdhDsAs7T0GRKgJ3P/MjxmfsALXVVNmopduv4QMDQtaZviQj8J56oYsrDtThJxMq6F3XytBMBdI@lists.infradead.org
X-Gm-Message-State: AB4q+uGBMGxfxFeYfroxUSSIlooay92yTZtpixgdgtePRqkpm92hGEW4
	gsdjxDGdJyAusn/bmQF0+X6X5FxwUBLXb9NO8qHyko/TYZLcTztbLEt9
X-Gm-Gg: AZFdTZeHTmbFQxhVObHO471k1oQdJ7aaQKm9c561dPX8ano9BVG9RMrZE6C4QA/uxMB
	DEvL3ITWwXhWoVnc0ctfXXoD3I3qftQ55p93H7g26RKKp18xx/AXj2zP6slWmSg+EMOrtUcDy+n
	3yW1lmPMx7UcWwUyIEUm1h7Mr5Au+jxHDX/WFh2BNlvop9L3BCw681tW6l68sTpA+d4I6M/MBZE
	P8MZ7/qJ/zkMYEWVko52XMJjiSUUFQ+vysuCI8RYbrIeWp4UCRizSoJt3j2Sxaz4FlIA/laRIsX
	2qOYhYMpMReQFs49P6603WHqOBoXXjj0gM9SNE22e2tGGQm/n6DSMdw64Oz2Bjb/u1NJrf51rcE
	rREsLbrMx+8RR9u7MnCcFWznL8eYIMSQ33aDfq3UovS6efVjtb/gAGKwO6GhfUc56eAj8UBCMlo
	vQlCvSJfb0eCOowiljG1+yIhUDc311xKy85F6QUyzFKs++QgYXVgrk+1FAqQYn5k1PB6VaaOMiY
	TIWWkKCkU8GrOQu357WJGbmI7R4Nc8MGOgYhe/yHy5eERaBPOsU8euLyPHKBg3ND5nKc/bVfIoG
	oK+1FmgEeDYBOpkCAjnM7N0VVV3E+78uSehJNmklwdxtj5dBdgvriPjT
X-Received: by 2002:a05:600c:3e17:b0:4bc:316f:8cb4 with SMTP id 5b1f17b1804b1-4bd8c4fbc79mr44673645e9.30.1797347845637;
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm4624770f8f.10.2026.12.15.07.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 16:17:23 +0100
Message-ID: <20261215151724.2641702-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com> <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071728_458508_332ED590 
X-CRM114-Status: UNSURE (   7.69  )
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

Hi Andi,

> Sashiko's review here looks legit. Can you please check it?

Yes, it is. v5 of this patch will make i2c_imx_stop() wait for a
pending interrupt with synchronize_irq().

Mehmet

