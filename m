Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9327606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IdNrxkHK;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P322Jbkr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=; b=IdNrxkHKGML+3UrJ1FlOP/Vtaj
	Z0ZLsXMZ0X2IlbiozQjIHCZdKYBBMrIF5cKdJWrzCxbgkjhL233GJvGmAxJ6J7KISq8Mxi4u9HxyR
	MF0SAx5lRBBZgTwpDUq1TJ/rDOz0Lo2Yi24GXRES3/jjOSjUNtatnldcSSqOLItlCIZuAuRUSH2e6
	KfiVpAQ0yThcVaKBkgc39aONSBCUb+jPtgDtKEpoCRZ6igzafpYk6Wyg7BFn8BJWpteWwQ4ufm0AM
	JoqAW15nWwBLB3razqJLmMNcGIJYGvnVNHOA8CXd2JjNUqQ9VPJhz1UF3gIw25HLzErvCToHX46mN
	pCVrItmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3q-000000020cV-0UhJ;
	Fri, 18 Dec 2026 10:19:38 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3m-000000020a3-3u6Z
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:19:36 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c560b2eaa55so253963466b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=P322Jbkrog81pIVxkmw75UloW+FIo57M8My0VWLo1NvA5CyaBFvTbTUVTEvN2IhhWK
         SDFNmHshErcbikzxEdTIe9otEUPRdCUKs7dGU/NZClmxu/lEsPFlBWk/Jai0d7nCeUIe
         UijmhLQrJcYFU85ZNtW319jyH/txFDvaaS7cW4Q+bVlyPOwjZK1ve+BnRhrF1ZJlcPRQ
         dUExFjTzbNmtBDXPmAFIwm+oKM3e9ffSU/VKhvrvITbJecWQZ/QOlMIOLwJHBka66aom
         aruAVOvgI01RzerCNXeR95aKUjxfM1bhvYZ3McdPYeHoflhgplSMNnfoz0e1OVR4BFI9
         Wlzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=Xjq8v3E4BxMkyAbxYeYz01hCjto4FmjFeEilLZeMvsmeIOoTXcUE1BNl+Y4G65seeT
         2L7XgIj6WX5uapyPsAtxNNQPEKFd/oZiJK4K9Bd+9sqJl+xClNLexI7oxIkGQyiJoDap
         FQPLl6HDwrZ+x/tatxJDvcsAkiJUEkFwEqnqWi71ugLxf54zeQE2Xez4F7v4PaC1Fea9
         +EmKLkDNADAotEga7TPM67Zw/qpjT8iz9FvDBAOeiMj9pIbd0GS1a+ZB833qGzm2UV7s
         dxC2zcgJl32OZG2xZkYwUVmah9FNl23f2Ain3SfaGDpHDilWUdATPpPsH32hP+YvYTtj
         osYg==
X-Forwarded-Encrypted: i=1; AL+hErHsF5MetU8Bumrj0FgCtpcJq0VxT0KmyVW+rcVmNGj2E6Iozcl03GjNGQ1E8QIdIckjl2vlk4BGE5pMZ6BCjpIZ@lists.infradead.org
X-Gm-Message-State: AB4q+uHzHeIhfq1NXPwQ+x/x+wK6kz1R3lFVm6O/Xf9s3TMXylSVA0Ii
	ncIJ1XrvEyoEK4FmCnDiLvNz49xuiegulshL153QkzRH00eO44xTipB05qJONPME0pY=
X-Gm-Gg: AZFdTZdwMhrvgVaYxM7EctlkwlRkXLHQBDBStq+8tkgWsLwK/z0faoR2TTJJEru8pZP
	ckwbjVoHpSZ/MUEU7j0OQkSmvTLriWdHIuKAixk0JPikLcPJ694kQAGN9T5dALDbvYlVex56vaB
	FtzfXykNs/Iu6llPeWqxeeTl/+Nb7lCxrhgtanOPfW94KoF1Po7Pkv/q/sRcOO0GDzB7QPMa2FQ
	tlcbg55x3EYmnNHZeZFUK8V2uJzSlrk6YEC10aWzlP72xwCaPhq7pN0WNlBGBp7RErXRODtFztW
	ieXbvNsS+gAZM2YS2TLRmQkJ8jukO46EeE1e8EovxyqlQiBEquJvkHF41qC20C7YooFbmYRYEdT
	X50MQKKc+UkOZ3KjlVVLYVCIKSsM5+/xJDsrY2FG3FHClrgXbA9YojbggXVm2N7NlEACwttg4fE
	C/EndgpZFXa1EQrRFwA8rbHZrG+HakPnH17CkXgDEDKWBfqSu50JaQ7dwB17PefUoKPOW6+MT8o
	ihKFSUmtfePafbavdzON8S8/iSKsWdCQ6x1WsNbpsEgsUK4J4C+oAemUg58GT6y+5o/Mhz69EOM
	0MUwwZJXfF1CgOL4F9vGiJteNdS5uf6tu1PXzkSPzZlyBc4YEf3SrRoWJjdScqaWSuLHfeiJa47
	tTALxQk4yUij1dwhW2r36ahpsOhPZz4Vb+Wn/Npvv
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr336453766b.38.1797589172973;
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v4 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Fri, 18 Dec 2026 10:19:30 +0000
Message-Id: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIALIIJWsC/43OTQrCMBAF4KuUrB3JTGJ/XHkPcZHEpA1IU5JaL
 KV3N7pREcTNwBt438zCko3eJrYvFhbt5JMPfQ5yUzDTqb614M85M+JUImIDbUKOcE0ahm6GkMv
 9qMbcAimNqR1Kx4mz3B+idf72tI+nnDufxhDn56kJH9t/1AkBQTthpM6Tanu4+F7FsA2xZQ92o
 jeKxC+KgIMQJTq1c9VOii9KvCjiP78SmaqVpgpJKymbD2pd1zs7Zf39WQEAAA==
X-Change-ID: 20261119-gs101-usb-phy-orientation-44cc8f14f020
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021935_000864_4B717B83 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series contains two fixes for the USB 3.1 PIPE3 PHY initialization
on Google Tensor gs101:

1. Re-initialize the PIPE3 PHY from the Type-C orientation switch
   callback when the orientation changes while the PHY is already
   initialized. When a cable is connected during boot, the PHY can be
   initialized before the TCPC reports the orientation, and DWC3 runtime
   PM is forbidden by default. Without re-initializing, the SuperSpeed
   lanes stay programmed for the wrong orientation and the link comes up
   in high-speed only.

2. Apply the existing gs101_tunes_pipe3_postlock[] table once the PLL
   and CDR have locked. It disables the high-speed RX squelch detector
   in P3 / U3 to save power while the link is suspended. The table was
   added in commit 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos
   USBDRD 3.1 combo phy (HS & SS)") but never applied.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v4:
- Patch 1: Retry PIPE3 re-init on replug in the same orientation after
  a failed re-init (Sashiko)
- drop Reviewed-by tags on patch 1 due to this
- Patch 2 is unchanged from v3
- Link to v3: https://lore.kernel.org/r/20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org

Changes in v3:
- rebase onto next-20261208
- collect tags
- Link to v2: https://lore.kernel.org/r/20261123-gs101-usb-phy-orientation-v2-0-3361fa5f7543@linaro.org

Changes in v2:
- Add patch 2 to apply the existing gs101 postlock tuning table
  (PTS_PIPE3_POSTLOCK).
- Patch 1 is unchanged from v1.
- Link to v1: https://lore.kernel.org/r/20261119-gs101-usb-phy-orientation-v1-1-bf3c4bbf328e@linaro.org

---
André Draszik (2):
      phy: exynos5-usbdrd: gs101: re-init PIPE3 on orientation change
      phy: exynos5-usbdrd: apply gs101 postlock tuning

 drivers/phy/samsung/phy-exynos5-usbdrd.c | 70 ++++++++++++++++++++++++++++++--
 1 file changed, 67 insertions(+), 3 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-gs101-usb-phy-orientation-44cc8f14f020

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


