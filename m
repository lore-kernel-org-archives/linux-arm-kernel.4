Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98832606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oYgbqbFk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHOQFr8e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=; b=oYgbqbFktD4rft0gviDumxaHUb
	p+JlOpKosKLUWwo2QpJZdL7EoRX1jHqzlV6O68p2LUER0JWFgzfa/CpJz080CTt1CdsE4+PJuNrqO
	LhtPAVH2DLLw5kCmdJOPd0/6dpik0HSmoSuupk3DXQyNUXpz3EIAbpaKC0ddi0BhmzeERPYSXufux
	ceNF7YvDL6bDGdrhiKQ5SpUZ5x+TyZIJnjm0iYWZfT18s8dZnP9qZO8bY1IIiIJGhDDaRESxl+cxk
	AwEqfKI9pm3L3ATALNB16+1LHODvE2B0FlG2yCLZydlU31vdvnI1foy+w9I1ymUam7IrvIZzKIUFr
	C5WfLs7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlLr-00000002Bra-2zX9;
	Sat, 05 Dec 2026 08:42:39 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlLo-00000002BrG-1IJd
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:42:38 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1068567a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460155; x=1797064955; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=;
        b=uHOQFr8eiyBvE0CgqL/8quj5pySTphePi1/dy7P71wjDLJhcIyllToc3cC+o2wobd8
         Cl/BQESYiLqes+VqOyTNZmb/9gMdATNkNj2XfcBMnuZJ8/qmBr+e3ToFPpTsU7EbZhot
         gZdccsS6dP12f21ppkJSE0bAlzf4AvGgQvvn0eks7uxKQm9XHxpBJC/ubWY1KZF/o3f1
         jtsnS717kz7hgb5KU7oh3cVEjgJ39HrC8Lqraw25+3xDHkbmtr68TaYxXgOJgHwLjEsY
         zi8Y32qmpcbIduMCsf/YX6vUeBW/cZmm4q2eBmqWhOcaELWDfCatLe4O7RCdepa9GJNf
         Qfmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460155; x=1797064955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=;
        b=eZNf0nFWDunxtjbNu1vtFLoSGz/O6PiJGX3Kf3Vv6WsVferLAfz13g31Jy9obzmrJS
         j1GaSi1+y11gsEJQn3YcKoSmIrk0q7MGmEujDtd1wdIKPslVzqlZi+PCPf2XgU8Nliia
         ee5R9bdcSeEco9oSJZCM58sFGRLudZ+/INdvQQDFmu0wtKuQ/NjMAorWDa81KdTrRPJg
         49GD2e7svlHfEEmrBxTFcmCWvz1zwhQHFlq6gS9TERtUAMLDtkf9p9YNNshAYMmDJqax
         loxdNloCntpXXp83edujinNWJ8xl2KpPAe14Ac/FjoM0cEzBFZnoDF7X6TkfnM0ohZ0D
         2mpQ==
X-Forwarded-Encrypted: i=1; AL+hErHjStIJnjlQ/z7vn1KIkdtCEbSEvRge+YzKOaMYhCKWYrJ3Xc1ouzcI9VLldVu4mblLslMptFvm1Db97d2oQjcq@lists.infradead.org
X-Gm-Message-State: AB4q+uEFQP9+J4My/+aTZU0K+zsbZ2QSRqtcZ7do+CvSxRr7skCP95bD
	58LuCQle1v1+ozCvvrmKW21r/0Efz/ybjWoB+M+hUdvqzBOjj5rWvTjCveSo6rqM/kw=
X-Gm-Gg: AZFdTZe2GjmGoz9Hix9pPEMcL4qEHwNOVZBjXHj2jMtDLWfXzPi0O4ypzissfUDW28G
	VDTNcmccDEAyg3R/x0vGGEeeBumMOT/cMVtaGS1Es6QwCY5BkLFDohJLyjXT8rpZ3gCCJ2E2ujM
	deqcyc7bl4gQVxZYMTMUIFrfYoNUd1nu2qwIzuOEGsxF49OmnSTZBLD3UuQn2Nq31X9nnA+MNqA
	nxpuvlVppnzqQ0B2a8O0nJO3lhlgHsiWYx6s4t+Q/sIQAanhFah/5rHIxaksWtYDvmzGT9DpMoj
	Aih+sjjxmpb0fAISL+i4DopagVNDeakRzo4yb6ZTxtCdkf1Z4Xl0cpfvt/ncbjW9eEpzORkZUNO
	OPE20+UYyUYyrfwHJj+AuWbSwBYd+Hgtof+HGm74rEr1qns8pskCVHIrLyaPqTGfCdyg/MMA8wt
	ZJo71Hzr5MXBXzw6jeYyRHWhmVBM81lqE1d4MSYYU5A7sHBN2NDUmar3ODJSOGJq1ocfKS/VucG
	0HViqmw8QXpmu7h/hlJanx2X+2XbJocuv9VnnoCMtCbSN/hAGwIOeFgLNzx0cZueJczosPcwQm4
	LdEL8x5fCYr7xEcM8MSIvkcRM0Jm6YVg5/HxiGqyvGcvTZtpaduQfPVjK4H7tjOD06SMmT4IV5f
	b3nYsW1Lb6CyE6ihbiQtYaA+5/AgbkD0QyDSSz+upqBY=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr3648468a91.14.1796460155302;
        Sat, 05 Dec 2026 00:42:35 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:34 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 0/5] ARM: dts: bcm47622: Add RNG, GPIO, I2C, DMA and crypto blocks
Date: Sat,  5 Dec 2026 16:42:16 +0800
Message-ID: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_004236_483940_7486D541 
X-CRM114-Status: UNSURE (   8.13  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the blocks of the BCM47622 SoC family that existing
bindings already describe to bcm47622.dtsi:
- iProc RNG200 random number generator
- MMIO GPIO banks
- BSC I2C controller
- ARM PL081 DMA controller
- SPU-M crypto engine and PDC mailbox

Not included:
- WLAN

Note that on CFE-booted SoCs, the RNG may be locked to the secure world
and every read register returns 0xdeadbeef, so boards booted by CFE
should disable it.

PDC mailbox and SPU drivers does not build on ARCH_BCMBCA for now,
since bug fixes are needed for it to work correctly.

Tested on an ASUS RT-AX55 (BCM6755)

This serves as a complement to this patch:
[1] https://lore.kernel.org/linux-arm-kernel/20261204151052.393800-1-wafgo01@gmail.com/

Ho Jie Feng (5):
  ARM: dts: bcm47622: Add iproc rng
  ARM: dts: bcm47622: Add GPIO blocks
  ARM: dts: bcm47622: Add I2C bus block
  ARM: dts: bcm47622: Add ARM PL081 DMA block
  ARM: dts: bcm47622: Add SPU-M crypto engine and PDC mailbox

 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)


base-commit: 32c2ae169607225211092a0cfa58eb84e6fa0778
-- 
2.53.0


