Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327ED606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NWp4m5Cf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLJ0ELMZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4r8oTiczfqsD3Uzt41ekGODWsmKEdQpvexvBm1S0Z8Q=; b=NWp4m5CfY8rymJ
	XX2870BvLgf9BH7ZwLRHgVaUiXr9FuLDFUg9jcejAQyxn8BXX6JHAY0d+pu7sBzeewLPJ9i7DdsE1
	1u9KbmySHZ+DLJMxZLJCZC5JiZ+RLByQhRiH0KZB5pEFcic3mV00Kd60JIDaODi4cgc0EEZbMw8B0
	jGXk8aK7RNrtzcC6+NZkfY5DwwqZv/r/i+CjPrk71nV7PiMUnwRIaMKqedra9H/ZkOiueniwUY/eH
	H/kDmOykQ3ipG61bCU7BqgfXquPnJXomaFJhK8aNdfWvSMsTQCU/O5NsJTM8IeoBWBhKdpB0oKy3+
	MsG1XhC0k3NtbAXScWkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHy1-00000003znk-3jxK;
	Sun, 06 Dec 2026 19:32:13 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHxz-00000003zn4-2Nf9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:32:12 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so15688745e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585530; x=1797190330; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4r8oTiczfqsD3Uzt41ekGODWsmKEdQpvexvBm1S0Z8Q=;
        b=nLJ0ELMZiJy65b5D/+aH8Gez9ZXF4hZF6HbzNHS/czgLpwMyynq/uhx/R1WK9tsXk+
         Xh8H71DNIoWqbMHcy7t1wJ09ynOM89a2ukt6wpjdtptt1XBIA6kO6M4TlBpT85gQZNS2
         MZrug3vxYYioyt4qWOBztLM+oz4M3msqVcPz6yTckAiVO6shlIiGRgrFwb0ekWdzsms9
         fz16eChoLhWpZKXxD9ogevpkb681SEmVcN+fkvSl+X63ZXZrqO/+v3PJp6LVav4bu4SP
         GC3e0K9ylRLpa7uc2WWNoA0mG7BnaSu2Aa8Dk0dcidpOGbp4sm8EY1NJkBhfbw9SkLLi
         rnFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585530; x=1797190330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4r8oTiczfqsD3Uzt41ekGODWsmKEdQpvexvBm1S0Z8Q=;
        b=SbLDo5RR+aR/OrwqQNLiflrWCsW2iZsxFPHZObgbebQ/Izey5uMuG6Yg3fjPOwRien
         NzoiSTsH7VS+bIeyS9OWWNjj5g+xMF1jtJVn4qcANAWEdjCDc/kSpEYQHbceO0mv2vTn
         DiW7zoZO06P0lj1mPMn5F1f+OKB42jZ/EehY+Y3O97wVz75zvb587jxP+b1dyObLiMqG
         MZyUTvx38tOWHHAiwj3R+w7wF7JrHagiA0GmHyGUBuB1xdgIBXS6VAm9YXxv0Glqmz2d
         0wlxQNKPAdDG3J2sbsBtT/WpHchBcGwqh57JN2KzABA0gqwnUf11npAhra/89xeuDB1P
         sijA==
X-Forwarded-Encrypted: i=1; AL+hErFs+fxZPg5WxIi+Y9gKbnpVw0GJ/I9VP9dyk/tdE/XYodQ8utAYXSBa462umhrexerVI9bHDrE6wSGZ8OWG5SfP@lists.infradead.org
X-Gm-Message-State: APuU4Z8SeAwknNE5mBUpDh1YRUCd+2zvS/nwj8KBU8QMExrJ5HR2sADW
	IhnqLikCYQz8mmIFMQ2obhWAjBBKHYKsFQba5XRuMZfTHmSZRa/YzdoR
X-Gm-Gg: AZFdTZfSMkRFD/qRxs+un23993ZE2wrtNha8Deh6u2f5p7EEN6iulihiH5mmNt9RRAP
	2t+mCuH0A8cKMUMW1meEHf7iFhbPhgwm4wgMdv8JGqSp/5+wCp3wXh8KVMKOwyu5/Nd6qD+y0k8
	4aILqaZSmUODh8xwoIWDmdq/zzzKmsRMk4S20WbnWqYvwqx3EZoLKyw134aMPqBvORPfO1dytAI
	XXKIji8IXW7KUsa8aED5OAgieNA2X9IYbPxoePoXpxp7f8BWOEtx91JQRAxgFpVOGRthN7w4Zeq
	bS8mV5u7AIOwL250w9c5ORrbBoLuCwLeFlsSMU5h0G8ws0oXQF2KhYABkUt0Q1v0xCTU7YRacz5
	A3t+QnYMCY3nERbWRlw7fxsTRHh5Of8jHOTIDXYuCRTB0cns+Gx+W6uuAwGvUBnfkArzbRBf1td
	2swfGsrSajW440YiiGB3GQrYd5ktB/zqWxSFsI+nbXooWqW5g8Z6zXu/IsGD2NU+MNRtg/jRgxM
	ktOBbM4ectP2xzBxBPoT+FQ34sk1pqZbUt/x2XiSHScuXteW6najYJ/fFMHgrCJ+vuyPP1YHaQs
	a1HydZbq3V+0e4tT5bk4VDIeD6wbKeX1CZpYBELcTH6+Z1M=
X-Received: by 2002:a05:600c:e551:b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bbfb24c6dcmr30202955e9.11.1796585529603;
        Sun, 06 Dec 2026 11:32:09 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm18961906f8f.22.2026.12.06.11.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:32:09 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp secondaries
Date: Sun,  6 Dec 2026 20:31:56 +0100
Message-ID: <20261206193203.136205-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205080738.1477219-1-hjf3108@gmail.com>
References: <20261205080738.1477219-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113211_614599_A36777C8 
X-CRM114-Status: UNSURE (   7.59  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 at 16:07, Ho Jie Feng <hjf3108@gmail.com> wrote:
> On BCMBCA SoCs with more than two cores, CFE parks all secondary CPUs
> on the same mailbox. Extend the brcm,bca-smp schema requirement so
> cpu-release-addr is required on all secondary CPUs, not just CPU1.

dtbs_check is clean for ASUS RT-AX56U (BCM6755) with cpu-release-addr
on all three secondary CPUs.

Tested-by: Wadim Mueller <wafgo01@gmail.com>

