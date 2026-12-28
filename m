Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DB9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 00:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2JRrCA86;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0h2F5Qn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=; b=2JRrCA86PT02qW
	WQ3WQ1EWCSzEQAyuIUVpJAM70+FVIMwXDE/uWNQqzcE5VmWiOuFXzS01ttFXvPCZlU4AoQZeKuz5h
	yOFr5pZz9tvz2RJL3gPDPGn/XZ1gG8dTA3Ku7oOA06iXcet+8lpn7lXbwGwybdA0dw4gBrIixSL+c
	pj6SlU4mFfnWvrGEsBRhTuhKf4MfwRotzoRdEkz5QbOg1koOqa5ZLvYEYAHkyJ2z1FupjER4onhXN
	54kwsPY79qzGGAfxF1wupBavXgKcB0j1Ge5wie/cHfziGawxp93dpcIFBnL01SZH+0AbWS2VrPq2Y
	6aysOMdMwP0D0AkqeNTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhyBl-00000001Nc2-0R3N;
	Mon, 28 Dec 2026 00:02:09 +0000
Received: from mail-wm2-x07.google.com ([2a00:1450:4864:31::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhyBi-00000001Nbg-2pwq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 00:02:08 +0000
Received: by mail-wm2-x07.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so7799505e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 16:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416124; x=1799020924; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=l0h2F5QnYtSG+lPJslRHeXn20vXIbMvDcQ/EsNcqf5EH6lcDw5OvWiZp0wz5Vr+9Kd
         rHSRdfNloa47vC3/WbnUQ7wDDIlRjr62m0ufBo1bYU9WrfRX+eeanqJR1UAO30VxAPPO
         T5pcWY/OJdxn21x6KDQ9ZID0BI+D/8KjqFepEzyc+acINSqQfvQuNw4cjxMD/HVG/5Lr
         Kcljim913Ydq/tDBy+cmQV7Ten/FX0R1OLBFCVO5ougiebBlXmSEKH39Bwv91DCnG8u7
         J5fz6pBa/p/yFKHhNQ3AxnvMlsAkM7CkSHLKuCs/SsFoF3JhRMNj3o5zgmMPAvKa/Zyv
         u3ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416124; x=1799020924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=BoCx4j0N5ftlsDmMAXR692M22C/yYTZipiBEpT3M5x8wMxg1yW1056vEnqpCnW3/Rt
         1ggIwmsf1NH3p5Mupn9Bt18ogvJwC7xBk9f6nt7yESuO/+UFWpg0QZ7joE0gk0abY77M
         t70HxH+OD3de2JGe0xBPO64Jj1dZQy5sH/9yxp5mj/RzaXwMkmqz5mXaXzC8e6ZSIvDR
         KAFfoKfPYNFXdMp9JSSPssCG+d29sIkvFp524ba/IpMdsVZ1M8gKn413lVlPONcJRvo3
         ZJW8I3NOa3EdcIURAJCnl2GAZUScrwlUQvSbUxlNCEMcszInj4r6tNSWKD/3fcLrU60y
         hnGQ==
X-Forwarded-Encrypted: i=1; AL+hErGCGGn5ND+jmqopzSjNh2Sr5DVdYBZaAGntATI5ivb76BNmXm/qpLq0xIx9goZNVyP984xc+zygHggYU1pAv921@lists.infradead.org
X-Gm-Message-State: AB4q+uEQyc2PhfyoD5dcfktCmLrbUC7BzcvIz2jH6brAWrcvq1L99aLy
	nwjRIOXdpvn/TfN/HsMRXsVunQwFJ/vR2cR5IatP82QMdxq8gTymRWYY
X-Gm-Gg: AZFdTZcNMv+ursU/EMkfJyzWEzfqa5RvMUSb2PIyQ/ICn/xLCZjOnb6+fW99pVHUk3O
	xWJlNNbSFbJ9NEDJ4DoufayYnY2ZegEKFncFifEZ29//tdRnhJeI+UlhRuNBlnAvWsTQknPBtDN
	5IO+Iy2DWvoYpUP8uWDWUAet5/35G3+MbvhfWmSLDcdvqd7QqRUjx/jvXcjuQz/dfaYLakIK7Yl
	YhcosjqycND/YyBAbpyprFb9nm1CX34MR1rAnu7qJySOKwlwl7kVjSQgE8pVbCjWFsdvJX6mWl0
	9iaycdOx88jD85sIIF5yPffA959OYQ4OzAVcIQId1WucsIkeR5iD4ASyXEMrIlTZsupP9C3OALG
	SfbSlxwn1mbhj6glMKyfjfYPwXsGMkzmWBVx0X7MOMcalLAf6oMWL2iwvqRuRqVrkUXweKTKfYS
	8HfHVE86eY+D3sWBrP3RQW5Z0oVzGXDvdYqga3jS5pbaImT/euw0+eP3wfylwVj707HpEKtkBw/
	3voHJIAaUVUngUGPmsE7tK4Jw8p7GPaooRULVpMFu6dhSDl2hLieAWEy4nHGzAiuCYmUxso9V0b
	EE8kSUqLJP7i40o+E6P8Q/xipIp4SJVPC2kKRlm6ngQJl5/no4MBy2puTpIaK2kIHMz6CQVeC9u
	Y8Gw2rCb/15PGRnuD2QrftkNFUOTkCV02WQ==
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr303168655e9.17.1798416124147;
        Sun, 27 Dec 2026 16:02:04 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm56396817f8f.44.2026.12.27.16.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:02:03 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	gregkh@linuxfoundation.org,
	stern@rowland.harvard.edu,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: vinicius.eduardo.pedrosa@gmail.com,
	paulojjj@gmail.com,
	arnd@arndb.de,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/8] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
Date: Mon, 28 Dec 2026 02:01:47 +0200
Message-ID: <20261228000147.3435458-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220223254.3478569-6-alastair@d-silva.org>
References: <20261220223254.3478569-6-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_160206_735901_50B0E0FC 
X-CRM114-Status: GOOD (  11.71  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 09:32:51 +1100, Alastair D'Silva wrote:
> arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host

I tried this series on an Orange Pi 4 Pro (8 GB, Rev B) and USB 2.0 works.

Tested on next-20261218 with, in this order:

  - "arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support" v4
  - "phy: sun4i-usb: A733 USB PHY binding and OTG bus clock" v4
  - "Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains"
  - this series

The onboard hub (1a40:0101) comes up at 480 Mbit/s behind ehci1, and so
does a Kingston DataTraveler plugged into it. Six reads of the first
128 MiB, one every five seconds, gave 38.7 to 38.9 MB/s without errors.
The MSI-Lite domain at 4400000 was on while ehci1 was in use, and
nothing was left in devices_deferred.

What I did not test: ohci1 only probed, as I had no low or full speed
device connected. This was one warm boot, with the drivers built in and
regulator_ignore_unused on the command line, so it doesn't show whether
USB survives unused supplies being switched off. ehci0 and ohci0 are not
enabled on this board.

For patches 2 to 5:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

I saw that v5 will go back to the generic compatibles and drop patches 2
and 3. I have not tried that, but I can test v5 on this board.

The test program and this mail were written with the help of Claude Code.

Alexander

