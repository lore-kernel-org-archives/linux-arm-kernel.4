Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81516606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lVKS83Rg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQZGzFf9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=; b=lVKS83RgE/sobW
	bTCc+cxlh9cAybziqN2hjwdFQocWRxl1y7+Sq/Wzbx4hYyphlFMtNQgPtamlUeAyvUU6kKXvPLRP0
	hFFDRtKmlgGJ1sTlv0jYyfympGlRE4XFugSJF7coPAQSjBdiWFuIoUwBao75oQZLWJftj3wE0S8iN
	vAUgNExmU6vsV0ArbO9c7/hDrSf4in9lhrRyTASWUGb9C3LUsCI+YCkgAy6CSRg8Pqz2T5D0b3gp2
	zi0A47j/oNNZPBzE+UfS0DAwBy3octsW83a5xIrBkt0w7aBrt8zat8w+/eBe0JX2CSNnGVRQQUIzt
	kmBn734GEDZEP7pee2aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYO-00000003ovC-0hDB;
	Sun, 06 Dec 2026 16:57:36 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYL-00000003ouo-0fm2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:57:34 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so19192025e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 08:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576251; x=1797181051; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
        b=JQZGzFf9qPkDK4UaggvnWXh3nmGXdAGwb1g0SBRJqMOAhmeHgiJXxhhgcs8D185LKo
         7JovbCpr2PLQ2bOyb4WTcsQuz3VOvxRI8eplBXTerze11vigOpEsbQdoq67u2CdD022n
         6HfZyE3AW5S7AXY51KJdiSCnjM8dBA0rZ8C61BxLt3yUDoN4sxjqOc86pWaxMiYELyuB
         irV0dEoMWbdiLfJptLx1R9R7yYKA4fuzmCZMCxJYDeUEHmZnfH4x36SsIgkjYlUtj3K+
         nQAJa7ZI02rWqUSIGfsD1vhNFnIxgCu0kcukWVG76gFI6s5jUq7XyszC6gssbzHfRcRc
         DY8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576251; x=1797181051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wYrEz2WkFwAvQHEG67IfLrwzPJ4rQ7aAh5DPa6YAH1I=;
        b=eSGpSf8XGVBox48exNdkoeXoDJ3iH0uN7Mt8PhhoWry6YKCLoFrgB+VbefU1qDtUqm
         3xxowDg8PjvbzyCywUHMvEpYyJscdPurPeChJ0aw5+2re3vCustTFzMLRn9SPvaJQuey
         7GvIj/B9SImJ9gSxKkIyodc/OI1ONMIQ4DN66TeKbxh2kMYwHDSq5ufif1RI3WQgYrDH
         mrMfeXJw7xWM5Thpd9D2/tN4itwVXWUU+T0gGjCsa5PuYmA7yURcCtADP7TiwTfLFELw
         CRrFEldQq3A6rTPz/Up87fIOw5Dz34fDL1MdHH+sZa/1Q8rOHSgsTV3rB/Hw/Zjj1+1A
         D2MA==
X-Gm-Message-State: APuU4Z/vZ4gChHmjRnF82MW/wVa/4QzygjZeroskPPjuoD+4CvCtUyyI
	oGo5JM4JeXZ7/18tzl/kbpheQxr5vovGg/oHbXlj4uBn20kQICmxY2zi
X-Gm-Gg: AZFdTZcpYlK8wj8Fxg/0SeC9jRtxsG+Ol4wvYf8HKmPXB4GAbHfiLVsZ4mJuoE9wyQK
	JtfW0RpCBp6KKRwVn6VjSDKuLjRiWDOr5V+epEqSx67HcJFTTvK1xoi34rW3iDD+qa7otPOclwP
	vKkZjivHVndONskM+N0fMqLVvLmL5viBzCDmnIWM0zuPeqwRPx30XQaz95K9QcvlTih3TdewnBf
	z9Eg/jjlG9AbibsD4LSh/tHx6r28yeQN+wYuxFK96WmvFfkjRVVnJ+jlcCs/NwxKne0aVdtQpzT
	tr0Sy3yndTiClgwG2b3CYWPWaKlx+H2NIId7bKTQWEyG2CHXcpmKgjyNwEAQNu8RbOgmEOfRaL9
	rS9W7dNryPbZYFbDgnr4ynhotrFty7gkb9ZuZ3L8Kvqp3cD//lqRUoC79ytkNaAKLxWhJmXVrFj
	kUjSclbxXJaO14D5S+YXZiZEniAc0SJK5D332MFLwVjobCm5Kd1xwl7HNwvNXYEcmJFVhMVQHPf
	GqUeFQjNUGcHl/0feRlohR4Jm6u9DiamlsIRV0lFy4lX0F/jicmOjnBItmbs4KXIGjSzuPoyjyf
	mMR8lg5fQY5Mf7Lne3KnN4MBOGdKI7eEdZfs7xyZM1pYQGkA
X-Received: by 2002:a05:600c:c0ca:b0:4a1:dda8:eb73 with SMTP id 5b1f17b1804b1-4bbeb8d0c7bmr118596055e9.27.1796576250598;
        Sun, 06 Dec 2026 08:57:30 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm209205335e9.3.2026.12.06.08.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jie Feng Ho <hjf3108@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Sun,  6 Dec 2026 17:57:23 +0100
Message-ID: <20261206165727.71090-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com> <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_085733_212180_6D9DBCDF 
X-CRM114-Status: UNSURE (   8.64  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

On Fri, Dec 4, 2026 at 09:29, William Zhang <william.zhang@broadcom.com> wrote:
> This smp enable method was already added by Linus recently:
> https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103df2588d3@kernel.org/

Thanks, I missed this. I will drop my binding patch and rebase on
Florian's soc/next.

There is one difference on BCM47622: it has four cores and CFE wakes
up all secondary cores together, and they all jump to the same address.
Linus' code only supports CPU1, so with more cores I need the holding
pen. In v2 I will send this as an extension on top of Linus' code, it
keeps reading cpu-release-addr from the secondary CPU node, so XG6846B
should work like before.

Linus, I hope this is ok for you, I will put you on Cc.

Thanks,
Wadim

