Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D4B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DBE4lZCN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/C23vo9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=; b=DBE4lZCNSxsih6
	O+8KaMkZgcU3mZkJ3ThtJroCOgjTSdbz5HfHvUqaPspIZmp1ZmoSDlczf0BN4rz1Ksx0lpNPxvABL
	a5jjK4iJjRTT8DwU1Gsa3zcTueg/8Hel6d10PZ+Y7hc6JQXSeesv8O2BcS/t+hD/SlBe3ZE+Qa7N5
	LBzrgrA+zYTKXEXRCglDZAST0NEMaIW78YzIVxWQBA2eTk9NBDiuZfjfUGOm4bp926c8FA0Hax8uC
	YhML9Sptc5pzcaL0xVnUny3hTO9UhfG76aRbhQz+o2KeyVhEBNk9WivObjneX3wl+BQowySQxAFUb
	pUl7YfcN0VJVI//sz2IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMXb-000000034Vw-09jo;
	Sat, 12 Dec 2026 12:49:31 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMXK-000000034SS-0c7W
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 12:49:15 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so702752a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 04:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079752; x=1797684552; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
        b=V/C23vo985DtX72toBOEb+zfb/86VHJcR/e4j2PF1eskskJp/z5fW+3qj7tUeRcq1u
         MvYzwhUfJBLVGdYsYhveAf8+kbzEiqDdUn3Nmk5IE5HJKG8a8FzTUDShrf5T6Qu6BQIu
         S4eczIF7JOq6R05EDfvBXv6+hiI5BiynFgEn0XRaZlf9a1dh2CQD7Ha4vpo2vXEjsZEJ
         RoJqq6Eh4XnLz2h3UoJlIQsOB+2Alrtd4kKj/5A3Oax3ZU1lD1lKbA3AkPU64hDBKcYz
         yQWih6MYTkKTS/U2eSvKEq2tdbs30p8ABxzD/zST2FJj1coheobe0jabW4z4s+cr9XPw
         FQMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079752; x=1797684552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
        b=SrVliec0UE6bTLpYsYUaUe0uc9FjJ1A91GWl5lXhxTugR/oCzHbMM9YcwZ0R+28lgV
         FHUXOUYgxzFdKBUC6hns7oMk6hfT9juET6z8jNcOoPoW+7v7ZZEmtjC+lhgFjAndgJqc
         c/Lh8i8kc5L/Qc4IH0J5mtVP9WVO3NV455ZdRsdP/W44uTwWDGaXIZHdMjoRxndE3so9
         /tAcQ9gatlsJi/SbfxELtsaf5TZLFrgsu8fifGnk8YZ8fDU8q5dcxYtIHq2Gznb6apl8
         J2GhaXUs98WiISPI53nRXV3d5xMpuZJtig/JpspvdE9N9x4BBfqufXXvawqilEV8m458
         HzAA==
X-Forwarded-Encrypted: i=1; AL+hErFri5sQUTnpWg65vEsDpHlcdZXv31bmL3IQahWgmRUwqOSEo8je2wYSi3cs03Jt3G/6w0kGk3XehF+/zTmhXILx@lists.infradead.org
X-Gm-Message-State: AB4q+uFD9ZIvR+ob6W5RsQe3gBFytdhIH2qte93p9zZG6eyUgAUpoun+
	fapj4PVTTXE5EvL3DXD0lBsOYLy8g3DqDDQtw0m5/zT4IiCbSa+91R1p
X-Gm-Gg: AZFdTZeczzW4CNi+ZUo4ydjNfotYDxfrEgp6eDLG6owTwtjpRLYoH+z/tkAhfcOEUuN
	0c/lgosAWFmrXt/zMz4YhFNl7tnG2IX3H0xZ5GOwx1x4jHJNAOUfJ/gunM2TzSY9/ci1f2B1g17
	hQpa1SEBD/SWdnMlHMNsEKPD2y+XoYiQIUhnfXL8klzZPwsLX5DyYZEOcJduprcJnbZkEu6sB6c
	RYeYQ+1Gx7uakJ1c1gG4sFpHouz1h8HxdV6e7tXwEcQUYHA/or/BRu/EQ15rNBSrXW6HOHKNvWQ
	jqIjbxLvLxtvvUBAmFuURynUNueVfNMjUAY8F7DvHgRs4u8NguaZBNIKb0RsX52+W5fLZCILJka
	FpfQtTtDOn50TZZrp9aUjH0mNt6AIMnhl15RbdlpmImY05yxGTxHIZOfQ0dVpkJgZqF7BpLlUvC
	BwXhlIj2a1W73vMF9TptRw4Gc2SslE5Z/c8L0indx0dPqrvIDkbL5+NZjI6RWqWv0GOGjQ1WAQV
	S1fPmrecHuHGYdAEXVipW4FuS3BacaMAEI1qhs6F7uJXXH3MU1GS5bPwcpWDRuUxhr1Lw+O+Svi
	+9IwJ4gL6O+NQE58d6ZN8ntPsZk=
X-Received: by 2002:a17:906:c14c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c55edda97e4mr102483466b.21.1797079751922;
        Sat, 12 Dec 2026 04:49:11 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm189985366b.48.2026.12.12.04.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:11 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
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
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Date: Sat, 12 Dec 2026 13:49:08 +0100
Message-ID: <20261212124910.1492548-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com> <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com> <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_044914_258380_B3446FCD 
X-CRM114-Status: UNSURE (   9.71  )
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

Hi William, hi Linus,

On Thu, Dec 10, 2026 at 06:25:36PM -0800, William Zhang wrote:
> Timer and watchdog are two different blocks in the bca chips.   Agree
> watchdog@480 is the right way to define it.

Thanks for checking. In v4 the watchdog is its own node:

	watchdog@480 {
		compatible = "brcm,bcm6345-wdt";
		reg = <0x480 0x10>;
	};

like on bcm63178/bcm6846/bcm6855. Then nothing uses the TWD node, so I
drop it and also the brcm,twd binding patch (1/4). v4 has 3 patches.

Thanks,
Wadim

