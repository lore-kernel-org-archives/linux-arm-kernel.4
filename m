Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2597606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B0yWUGFR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Da6w58gg3yyQ0Pq0WUyPqWhVrbCbyDmCgeqs2+SpHTE=; b=B0yWUGFRtvmcRq
	twU//W180s0n/IKMbiW9Ij08sBfnL3JHP2vb2bLoxLSnnPB2JZpvvGlUQbeSadJtzFoB6fEmxYfMx
	g9J6/LW3BVB/wKAxuDQh7gaaUIERp5tkHKEyPzHaQtRcFltEQ+bnTE2bdukWYSRLwl7zQimDypjTP
	+HU2UE8Y5euXXRhBpRz5HolyDo2SQClAjl0UQpIPiCLPZ/SonuIqaP5V4boa7wV5hnRXGAUr3KJZ3
	zA3Q6aE6gYi4OzYTXtFJH44FYftwa6mwX9dmMVkFdxm9Y5vcPecCb+drcm0ks3qcxFP6XWUxW+wgb
	SvuFuP3HhiziYOUN87lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgU6-00000008aKH-2NHT;
	Mon, 21 Dec 2026 16:43:38 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgU4-00000008aJJ-0uOK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:43:37 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso11928585e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:43:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871414; x=1798476214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Da6w58gg3yyQ0Pq0WUyPqWhVrbCbyDmCgeqs2+SpHTE=;
        b=ooRZZJV27uxdvoTJfJqEVZo1BJ2szBbWgK7iP1tkJAval0w4EKFXmNxxPNq8a0Mmyj
         llVpOjcAWdbNdkjQLvmid6t3chq1YK2lnIsRrfVdYjOxiBvD3NbArYqUJ8dqjMca6e+2
         U3VX5A/PkpjfPRBw0H9yoszHZMEq6QOSzXVaDlcLBfCW+/u2FbDYRMNTgT0fbOMG/zB4
         WJoKP2l6pfUwRzMK2uPh6vHFs+rPrC1oiEkHH6/alBSDh6KIXZ/8PSkMZmQy+xJItvfI
         nPYZTglKMnz36B2O3OYFRccZeZ3l5LKLrsV1Jk59Qi5ZB84qNSKPvFaVqHZEzaLTZXrm
         +cLg==
X-Forwarded-Encrypted: i=1; AL+hErE+oki6F0PjaDXXSl/bO0mANV2fuPrAI7emO4Vwmeu6Bz5SEOtItcvUpxYRYJSRVMPG12I5JiH0RIJ0+kD3Flbf@lists.infradead.org
X-Gm-Message-State: AB4q+uGYXmBOujne+p+NXR6B0/N9+8x9g9oMosW+6T7NPmzxYSahszgz
	mrIoZ+aDeCJs4A/4lQAYJbWyQahxmvcuk1LvSr7P6Qbpvw5lITj3AUJO
X-Gm-Gg: AZFdTZeZV9bX8cCONduC61iJppcC7lF3BcglbZlbsNTfFWmVtQ8x+XGffeXBKD2Xxer
	tgD9F7z2wsPcVUEnfw3qvpFdW9U75EnyNyZH1XZvbjJWTjo31XS84eM87sdzHHP2jilL1hXCT0E
	q/YyAGNFqAtHuDdIRhVAjWGx2wP1GsEHz+xGTcBmZ+wb09qxCFrblBCHZsZDGUiPHadI4ta6lQ1
	1F/1McM/RBXMpftVZCMkfFBiapdHeRa26Nz/Hcuf7vUxchdKnho7itHRUSPp3cI4ny290EzWPIR
	YcFACHEJOUDom5L0TrchIEk72TT6Jkk9v3kcLy7f2QhJPMlCDXPHc1doJBZiKybZPvBHsEuIRWR
	Q5C4ViJYMI8FjBBHxA2AqlMEcqE+2H/P+0z38KWiJs7c/wLH2f8JMYjyS9ZvpPN5HL/RHVxHS3r
	JggXPN1akAPDmOVF7D8Tlq39QJeP5XJuXiBvMRG1j1XoE97w1XzP9ojBwCvJYNp5wXJ+uvM3iLC
	EKG/RF8ZprHDagfq3EqpHyYA1+rfxYW8XySJa6cWylf4wilk+JCejlCLNU2wLH1srf5/xlG7EdX
	Lok7aIzw5+LRojXCFHOp47q9uEj7h7/Aprk1Z1NQp8h8QFQeDRyGb9MgF7vGD75H3X5kmgn7wLn
	Tv1Qoai00fWtWGuKbVqcnwjAk1c/lOZwIxhf61W0zDYxB9w==
X-Received: by 2002:a05:600d:13:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdca557379mr33516425e9.5.1797871413922;
        Mon, 21 Dec 2026 08:43:33 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm268177705e9.2.2026.12.21.08.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:43:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Jerome Brunet <jbrunet@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
Date: Mon, 21 Dec 2026 16:43:30 +0000
Message-ID: <20261221164330.335061-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
References: <20261215224031.292008-1-tanure@linux.com> <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_084336_269565_7FE73756 
X-CRM114-Status: GOOD (  24.51  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

On 20/12/26 18:24, Jerome Brunet wrote:
> A setting as close to the edge as what you propose here can cause
> occasional write or command errors in the field.

You are right, it is too close to the edge. On the T7 it is the upper
edge, and the default phases do not work there at all.

Ulf, Neil, please do not apply patches 2 to 5. Patch 5 enables HS400 in
the VIM4 DT, so it must wait for a driver that writes correctly on the
T7. Patch 1 does not depend on the rest and is still good to apply.

> Can you try the default phases at divider 2, without the
> tx_delay override, on the VIM4? A sweep of tx_delay against core phase
> would also tell us a lot. The sweep must separate data-write failures
> from CMD-response failures, because tx_delay moves both.

Setup: one Khadas VIM4, HS400 at 200 MHz (800 MHz / 2), tx phase 0. At
each point I first look for a CMD input delay where CMD13 works. Then I
send up to 64 single block writes (CMD24, no retry) to the boot1
partition, and read every block back at the driver settings.

One column is 2 steps of tx_delay, from 0 to 62:

  core   0   DDDXXXXXXXDDDDDDDDDDDDDMMDDDDDDD
  core  90   DDDDDDDDDDDDMMMDDDDDDDDDDDDDDDDD
  core 180   DDDDDDDDDDDDMMMDDDDDDDDDDDDDDDDD
  core 270   DDDXXXXXXXDDDDDDDDDDDDDMMDDDDDDD

  X  all writes are good
  D  CMD13 is good, but some or all data writes fail with a CRC error,
     and the readback shows wrong data in those blocks
  M  CMD13 fails or is not stable at any CMD input delay

So with the default phases (core 180, tx_delay 0), CMD13 works but every
data write fails. No tx_delay fixes it.

With core 0, I also ran 4 MiB writes with random data and compared them.
tx_delay 6, 8, 12, 16 and 17 had no error. 18 fails sometimes, 5 most of
the time, 3, 4 and 19 always. The middle is about 12, not 16.

The CMD failures move by about 21 steps between core 0 and core 180. If
that is 1.25 ns, one step is about 60 ps on this board.

> It would be great if you could test it on the VIM4.

I took meson-gx-mmc.c from your branch (c041b02d49a9) and used it on
next-20261215 with my other T7 patches:

 - eMMC: HS400 comes up with core 180 and tx_delay 0, but writes fail. A
   64 KiB write of random data gives an I/O error. On the same boot,
   writes work after I change the clock register to core 0 and tx_delay
   12 or 16.
 - SD card, SDR104: reads work, but writes fail, so the root file system
   does not mount. The same card works in SDR104 with the current driver.
 - SD card, high speed at 50 MHz (no sd-uhs-* in the DT): it boots, but I
   got 6 read I/O errors in one boot. I did not test the current driver
   at this speed, so I cannot compare.

So the T7 does not seem to place the data launch like the G12B does. I
do not know why. This is only one board, one eMMC and one SD card.

I will wait for your series before I send a v2 of patches 2 to 5. If you
prefer, I can send one with core 0 and tx_delay 12. I can also run the
same sweep at other dividers, or test a new version of your branch.
Which one helps you more?

Thanks,
Lucas

