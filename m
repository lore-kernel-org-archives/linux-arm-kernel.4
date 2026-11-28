Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44CE606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 20:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gnkULNCo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVt965Gs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=; b=gnkULNCodmR3qs
	XF1zx1Zry1gBRpcqgyzJ/oayi/KcVVfpTwvn+YacgkuIng6zUEgAMx4MM7dR7m9t+AF3EH2LksjAM
	Q8n+syhB8L24NN5wL6zXJXGUI0hhu8KKJBvxB2AuUemPSAl+fArAaDjVZLJ3t64qhH6i1Ktl94Y79
	Rk+VmTo3zpz0Y5h0qyS8uBwalL44WS3iWxN6OZ//J9MCiUvc4I6pnz4bfElk4gpWHdyqQ/AGJ7Eqx
	DqY/5bN4UxSBv/xGbP+xttmCRATVOhFk4Ry5IFzlRX+mNFTmD9jXqW8+Y4ctha37cpwY5dCE5uK0t
	YOL27zfzLYl3z30+iGNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOsd-00000001ALQ-1oQT;
	Sat, 28 Nov 2026 20:18:43 +0000
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOsa-00000001AL4-3Hou
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 20:18:42 +0000
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-71ae5389c00so5727877eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 12:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795897119; x=1796501919; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
        b=WVt965GsCPSn+r9P5ni1ZDBalNIal7Ld0BF3b5/3FEUnrSHgb3GC+G4oqZhYupwS9g
         Y0u9l2HQ4oeLhQe3m8HzNMF7nTttq7Or+zmiEzxxSXknIyc73l2T4zkDlXiUVZVtmcXC
         0Bb3/k23Om1HM1KZVNjnb4CMK0Py4+QKzouWX22pxW/19BD69Wlbl9bCjry/EkJlm1ar
         o41mhzaAvKJpfng1gy5giA0BSPvCBEsvT0wTs5zxNEtP5mEEYuCPJveTQrEGVNnu1vOj
         VAxRX6qlrU/Mh2lXZ9nyy1LcfUILDYDsjdI2+5rdtJdklisR62Ybt5XmZ/cd4VgnH7F1
         +YYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897119; x=1796501919;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
        b=JjY6Akq4g5V6cPzi6UCyl1Y3bGQgtkGQvBNbrRsvtu8jn9OLb6WWYx8n1BicyYfbqC
         1AKd6DrYWJyqrX4C5XKE235VVtak4til3OW33qwbUh2iR86bTSwU7EtHGyUTNaZkPjtr
         +K0PTWgLRSGqngewfbmLAg6AsvxPioPjHxxF8SQsZlZ2uLw8zZ5S7cvORmJLReap48dI
         ObQ9dMaBN0BnEUOkOkpcHZsbqVqcbMUCOB4UDhp8JB3t0cqUNelai5nHe67CfjZRabHd
         i6rXJ+stHCdrus+RORj5hKhH51haqmFJvnhSfEPEqgT8NBVlIcx5QvRJVj45NM457pSg
         L3YQ==
X-Forwarded-Encrypted: i=1; AL+hErEm6srIJFfL24cuW7Kh/Tfu23za5YfLj37EdFwzHIgKOagW91N7J84Sqzqznb37Q91ZoQMISiQ66OehWdx9xSO6@lists.infradead.org
X-Gm-Message-State: APuU4Z8frbaTVYaGjbSpATVSxH66YOdkW6gkI6GPQjzR+GL1igsmflWH
	Q5WpyB0G9a6T9BvYkg2ucO2x8ty1FSmewL+eb97T8T5jXKVY2azioMfPl2KMbNDf
X-Gm-Gg: AZFdTZf7bysy5QTcJZps8dAmkk2aWXI1f7Ckfej7joHTXyzKGSldoD8KGuxDhQzcEdW
	fm2/9fYbv63I19PeDLYqwphgyXZrlOoS490DEVJR32KMP/U1GrVC2CgGKNh+s/z98zr38Ap8Sy0
	XWmpiOFw9bTB+CeDKW6/scBbfS/6BvOLyfgzEdbkhdJFpQQJS0Iwwav62dP7QSajhFjSjsoU0cP
	AJRM9g8c/K9H33Cwj2A8CxPDPAnHbG3mBGOIoBvdq/jjXBeK0+g+4vQru5TBiiDlXOjxTkfcal6
	KxGZ7bUss88r1J+1bx2klaY+rM02SG9tFuxTa+PnEPU0EYSD+4CjUXK/rbzRjv19cUKgBNOdhPv
	yfUYdGIN8M1hz2fWB/rHcfBuFo56fnPU4TOFVX8WeuUcPno2SjhMoojpYZGaJk/tM4nMIJEAybu
	TDsWPriZDMh4iX915+HgG4b5FfndTUY3wuParUUj8Qqso8tjmZftmevfW0g20zAIqzVBHQ9Y3e1
	UheUPS0sQCQ501JTp7tyJud6sC48SQBZlfxj3otvkoF8nMc9AoxXBp653kuI28SQV+VDSv5Tkhi
	Q/e5Iixb/l4EfYQarg6tu/Y7TiJ6/VHwaVrDPCrbSIE2fEDTpsfscPk6RLY8W7tZuByYpYcPnXi
	lVkGJHw==
X-Received: by 2002:a05:6820:f021:b0:71b:7f47:4ea5 with SMTP id 006d021491bc7-71b7f477464mr9878661eaf.83.1795897119246;
        Sat, 28 Nov 2026 12:18:39 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dde05sm21011285a34.13.2026.11.28.12.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:18:38 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: daniel@makrotopia.org
Cc: andre.przywara@arm.com,
	jernej.skrabec@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Date: Sat, 28 Nov 2026 15:18:35 -0500
Message-ID: <20261128-a733-dt-v6-06-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awrsYdpvQe15l8KX@makrotopia.org>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_121840_830426_D13EBD05 
X-CRM114-Status: UNSURE (   9.67  )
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

> Please keep it. The Xunlong Orange Pi 4 Pro has an eMMC module socket
> on SMHC2. Alastair's posted board file does not enable it yet, but
> the socket needs &mmc2 (8 bit, HS200 at 1.8 V, hardware reset), so
> that board would be a user soon after yours.

v7 keeps mmc2.

> While at it, the mmc2 pin group misses two signals the eMMC socket
> uses: the data strobe on PC0 and the reset output on PC1, both
> function 3 like the other MMC2 pins:

Agreed. The A733 User Manual v1.00, table 18-30 (Port C Multiplex
Function) and PC_CFG0 (section 18.14.6.18) give SDC2-DS on PC0 and
SDC2-RST on PC1, both at function 3. The A523 dtsi has the same pin
group with both pins. v7 adds them.

No board in this series enables mmc2, so this is not tested here.

Enzo

