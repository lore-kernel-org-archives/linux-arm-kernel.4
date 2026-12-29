Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4228606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 12:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H8GH3H2d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUT9qP6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=; b=H8GH3H2doC2xvR
	uEsq8IyndFqRCl2WxPd+Dh5KxBG6DRwVWphXudTki6ZHCf95UBj1UZrBXUgo3EuFCs2GmwiSeFSz/
	DhwgGg9SaB0RVdqH0bD8KvRt8yrSVaRGx6EskO7Rrvv9VkmGtgzETQTL/WNvFmrYKNuzKpXqGrtE0
	GJQc1qarogRhbMU6jgOa9srLrTZsWal9ICUBLaaQoYoK8BQ06HXS984qngBnSgGe3wPet8qzOLdrJ
	diuLuX+Z+R9QSPe0dNMja4FGIWYh5i6Ilr9nWiFi6USv2mv7B/sb9V5WkI4+7Qdd9VHu0+dnLiHYR
	e6efx85CIQtQ9bowXu9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVzO-00000003vE3-0UM5;
	Tue, 29 Dec 2026 12:07:38 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVzK-00000003vDg-3OIN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 12:07:36 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1b5d60183f9so4829153c88.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 04:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546053; x=1799150853; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
        b=DOUT9qP6UUTrbWS+SQDJ0qORbTS7QcLZH683gtyapwHbA5WfSBj0EtvNJRms0ktWjn
         bDyBs6T2kdNYyTbn2aIG14h0h90XqHtO8hpvIYI/uCQ4siA4rpATVsXfdEL4SwtGjCbe
         hmzI6kCNoNOMXYQnWgXqH6itZlEzR12cpuaoT3lrt+kjx0BbH9NXQ4kbMc/Sv6Hkgx6x
         TsIq2JWexDaqg0+XSuR+Vf1eF6cE1qLHKW8aChye/bNPaUX/AGoGU0QfalKpH5zTDktp
         IkMGr1M6dPX0nMe6MfhyvyNiz3o7EsG1T4M+KAOKN6srlhOBSWNW0Ke/P4sTOKg963Qx
         InPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546053; x=1799150853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
        b=1HhqWhZ0lTqXWh0PQcKSLjLtQbhot+ZDKJdRZyjSoO37bMM77ackuk1PzZQ9LBZi7f
         R/ZSpzgQgGQcC9oo4EiNkZiisraPNZUZtINCQWM39uncf01YL7PKKtfby2wUVDlm3++f
         pAxV4bdA5pycts1chUigaWUoLxqQ1FNni71ydeO6XObBiv8GmfeVSp1pte8UCIkBs/tI
         GK+pKU0Y04A+tTafGi3DMn910Sxg+gAkLWjumwje0P7ugGrk6zKbrbIx5nGdRfeoXxWd
         gtuHtdmuFWmsCi6SrTuvlb4UpI/TC1WMHtL458dwS1+3LY5OWgvIG6ousOGR2PMRgGcD
         kDaA==
X-Forwarded-Encrypted: i=1; AL+hErEdUPRt42CE7LTpyDjLPwxdf8g2vQrdhrcO+2vULINfJHRbO08g4Kx5wdwinfFqxmJz3QKzTwclumXjCkzjYpEC@lists.infradead.org
X-Gm-Message-State: AB4q+uFxbOAAcFVZEietxN46yKV9xp4F4OPywczj1y1AEKivNjTgmkYy
	utKq/PDUmjjWdaRNS8DaBbtHeCK0/HPstFkX3SlviC86MFwgzOMwxbssNfk8NL9vl4M=
X-Gm-Gg: AZFdTZegEST+q4BehDYiZtYnxv40wqbPtdIZMkN/UYD6AeuYv5HE13398ztS8boTyOy
	3S0pliXvwVfN3yV+27qrllPEOpTCrWyy2oCd/qWJOm/LlXHyRmK5mfzKr1k39UkSUXZS0D/iRrt
	2KXnq+tf151HuHHvzw5SYSOymAtBKiOOCdZph0jIJffULnJFfT4UJY3vhImkmFCT3QUbQH74KNe
	CPti5zRe3RTioSSkAFdzbgV9gm0YMxlC70K1QXU6tKUYekDSVGtMSXRKiTgOYxD/7dP2GRAipri
	jYqMuE/efOKd87DkvT/mNxAI7uxs4OQNfLk9KeEcPqO312oKXnhObgbec3VSFvzqC717ZPEu+se
	FR4TB8Jj6uJeMD1cCzMNR0ryhWD12L09ZhEZbfqBgNgNNNtNKXLzjRzFDGAgQB+Ti/eeA54UBwX
	w090MYegu54xpXdUg1gugJMSGOBfMfIsiWDp1IvD+YKUxIOJ4tfxHqFDzcR1SHzYIPdqDtLaNYA
	ENTv7rScIeUeos2mxu71IiyuJZOfW1vb1GbFOyinLfX3MveHi4VPRQ3pMxJiSWqQZqWDO8UQFo3
	rgo0LAu8uteAdHBGtsgIFhdN/gUY2DiV80+PJOm9izzkOJYp3COSva+hp0hutPaFmSN3xVTKrNv
	NdoQY+JPW0nRqTreIlx0nKUhtdbODa5fsjNwr6rSOegPZFgphMC77f5M7bwcfpFe0dIJgkX/dg7
	f2dOTAL9cXpGd9yUQSY2sng1225zVqe6do6q5i/wgwp1xRZMNnuBhWg6ym4WHLypucTnEhNDtUU
	WAlpOpn61AVayEpCaKtaUt4uq5DlnF7zxqD0KPTeLH3WgyF+mb/OJ45Y243v9dTzl5EjawiIy/k
	DEZJyO+0NBb4c2JOTA==
X-Received: by 2002:a05:7023:c9d7:20b0:1c2:7fa8:3186 with SMTP id a92af1059eb24-1c9b96cbd2bmr20051105c88.30.1798546053353;
        Tue, 29 Dec 2026 04:07:33 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm100891236c88.8.2026.12.29.04.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Thomas Karpiniec <tom.karpiniec@outlook.com>
Cc: netdev@vger.kernel.org,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Choong Yong Liang <yong.liang.choong@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Coia Prant <coiaprant@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: stmmac: advertise integrated PCS interfaces to phylink
Date: Tue, 29 Dec 2026 04:07:30 -0800
Message-ID: <20261229120730.1510570-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <SJ2PR11MB8401D53F5519472525156BA9E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
References: <SJ2PR11MB8401F5C3A075DE2A0013E063E4872@SJ2PR11MB8401.namprd11.prod.outlook.com> <SJ2PR11MB8401D53F5519472525156BA9E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_040735_059720_8A6C22A8 
X-CRM114-Status: GOOD (  10.83  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Sep 18, 2026, Thomas Karpiniec wrote:
> On qcom-ethqos with 2500BASE-X selected by firmware, this leaves SGMII
> out of the supported interface bitmap, causing phylink to remove the
> lower-speed modes of a switching PHY such as QCA8081.

I see the same problem on an Arduino VENTUNO Q (QCS8275, QCA8081) with
qcom-next-7.4-rc4-20261213, connected to a 1G switch. The PHY advertises
only 2.5G, MII_CTRL1000 reads 0, and the link never comes up.

With this patch the link comes up at 1Gbps/Full and traffic passes. I
applied only 2/3, and I could not test 2.5G because the switch is 1G.

Is a new version planned?

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>

