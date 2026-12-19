Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B48606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 16:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fxMAZnSR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDk9qlvI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=; b=fxMAZnSRid37M2
	tNder5MXNYSFvsO7aJCsmPx+XExOaFYyRq5qIhzIOMPSd8POnHqr/vlorj1I2pj375p6lMoLE5Vq4
	dZh3U8ZflwW+INegFOU4NbqH7c+4GwbA786yJGJKhmFX2m8rX8oM7MBInGwkLawySHdjKZEHlNRiz
	XrP4NvhkMxLXK2FwwgAdcImv40L0Lkghn5GVsGqJlzCzDFYJVKHJXcPtz3UIH0I26bKV2LWUxNvwJ
	CoqYZu3+4eqqkfEYsf/2wma0b5fc3ZTLII9Cpjwk95WyKSoz/ZS7wZcoAQpJCNIVepWCEYwyZ1S5q
	jxfxJrtn/qjRMFD49Eug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewx0-000000056Mn-2D0F;
	Sat, 19 Dec 2026 16:06:26 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewws-000000056JH-2cNp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 16:06:20 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3835937c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696376; x=1798301176; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=qDk9qlvIa02DpH/1T64VIiqHvRcIjwowymILUdTa9h/LUvjICjSL4BBuO/m3zt99Oy
         wGzgkBUxBzMLxjj7ELGc/4J1Qz10lWMIA1PbetrYo9oCa95Mc5sfHb6a2qTx0KPWHxoi
         FR8MVpEonw7eJNUO4XkpHLGAI3yeUo1vl7JWXViNRFcFHLOGieZ++HHM0AToAZ6R+dQd
         NlQLOEZeoUm2Vi92mRDFGSDp/CEy6TzgGiMOEPLptZ4M0EhOy1UPJKlT1uASyXXpp3+I
         LmbnsYoF6mpNwwWN/v+Lmubr+6C8PXmxlBu1k4lFBz1HhuuDf5Mty2hsbq/4Nt6XrDRk
         bU4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696376; x=1798301176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=Crz9iHRvgRYUrCZoEoCpyJOihn1dgOR6ZfyEy7bgd3BII9QF18TQuRijmDNju1isSD
         G6v3Tm/YeUsmAzv9WI/SlHAwdqPYb8glpjza6EDZk38KTIOFjXMcrgfukv+WW3/zysBd
         sem57TNLETe8d2qXkreshQAyM7H180kBja/c5fzMSVDPJhPdrvVab3MCQK6oyJ8i8l6l
         +x+Wy3/xbiipJa5wzP4M7AsA6flzLxo14D+YDoGVMpCAPmPqLTnWSjOS0S1aLJvY1W4I
         DXecPmy+l0t7Vfj8ZABR1n06akzn6+Qil/P9wbUhUd+jxlY/CD0EXqIyWpwiwn6RCRlX
         pGJw==
X-Forwarded-Encrypted: i=1; AL+hErFBsFBzjpd+G/tM7GjiR7hxlP0qrQAhgEFEbMi3BSomRs2O26azZOPU/VSdX3Ri6kjkuRENFzRm8DABdoyj78dK@lists.infradead.org
X-Gm-Message-State: AB4q+uE+HRV40ZCYuYIF0DYEh4Q8qyfamYUtXN/UFkH5a+MslMacvezj
	cpDFqrMH1Swlp67cKnrgCIYVaR6QGwHczkZBb5z7LQgvXMCR5LoASTFH
X-Gm-Gg: AZFdTZcGT1gDOWZQYKQZCa31lpGUuo/Jl2fOPWyal2uEwNIJuaiPgtU1EgcM9CKLf67
	52STJsPVaGOQ7zv04/J/3onfsUYwo7dlVX/zCLRGj8n1HLHrz+1cNXCYgxap2eqaJsWdqSznn9l
	HqXwkWGn0vItwrWlZAyhs/96lFVvXmgAVq/IRw0CTEmCgbyAKmUQ+x3r47k1yEsjtpUyo2P+G8W
	OxYlKZ8jbbhDbFxpUq9DMAyyUiURc9eP9CU15TCcwNDH0V558h8Ao+uNNlP+FR1GhFHlISotB6k
	ExAam2+9FvPkSG4X2q6Ui8wLEGocWNt9rwM/x2Dkzi0NPd0zQVbJHqFFui8+n3MWfRuhqufM9Br
	/svXsYCsHn+SgKYkp5ygsYgFLSrJSDCLjuxeSEQugeIK395KJBqixSXP4Nn/DqOwJH8Mh+gWxmV
	KFASRCNC6iu5w8otr9mh/Sg9+PUcvzVrrr03ZYTT+5tip/e/XsE5fNblyVkGpFXBeV+Pq4hOpEf
	aXCT8OqoXOp4DWBv3GzzPjVelMyfYlIzNdVM3+a27QEgAAsBeq0SvBiUOJSCTodATikMS1Wiy69
	N8MrMy8LWTDMDyqfLn9VCttPlklgZ2HsQwFIUX4saD36FhFZjI3tt/A3j9+B3URAW0i71S85wS3
	85koGXkEu8gf/chfWsofa
X-Received: by 2002:a05:7300:1495:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a9a516990mr2840175eec.25.1797696375889;
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] mfd: rk8xx-core: keep the PMIC interrupt disabled during system suspend
Date: Sat, 19 Dec 2026 16:05:46 +0000
Message-ID: <20261219160550.2496966-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_080618_685450_44B5C4FD 
X-CRM114-Status: UNSURE (   9.26  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Disable the interrupt at the end of rk8xx_suspend() and re-enable it at
> the start of rk8xx_resume().

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

