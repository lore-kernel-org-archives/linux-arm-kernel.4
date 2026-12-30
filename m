Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12565606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 20:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kZ/8d8BG;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=WyEWCCwW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QyvkxIpBVhbaC0ghmdS4jobvkZOBD/2PNe4WprfuizE=; b=kZ/8d8BG3yjD6N
	vlKP5+eD6+zBK/GySWpE8Mb/aklerMoENKZDZ94sT3QV8ARmt9Ln3TDtCjqoQ2ecMD4P/csKzksDk
	NokL2KMHtDFux3ovAhwyKrxWnq0D2tDZQhgElyWXSqXy0OMquqlF9ER9U1o/Qo/ZeS+SSpZ4gVuu3
	RSMR+R9KIpytl1qdtM4cynGP+vxXZdDQv7qcfWeeAw4CM3M3c0xlPPSDJwROqTEMSdHuk8FPJaqTK
	VvQqOWku4A4/dMJRr4/vituqOW/js6p5JFp4dyMEhX9yEJFr70aRidML0DytxiD/19BzIlHd6hPNx
	QXRIG16JT74nLrG2vd+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0R4-00000006Ns9-1KOD;
	Wed, 30 Dec 2026 20:38:14 +0000
Received: from out162-62-57-49.mail.qq.com ([162.62.57.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0R0-00000006NrH-3PCD;
	Wed, 30 Dec 2026 20:38:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798663082;
	bh=QyvkxIpBVhbaC0ghmdS4jobvkZOBD/2PNe4WprfuizE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WyEWCCwWkX1okFuTWZ7XCYg69iIHdMVbRvWTXp58Wbrr3fAb0LIggsGxUr9xw8455
	 W793qtFA2VfBcIua8LVpXEjCa2cN079ZbaNcDy+vb0oCso4dcLahYjk2TnRWHQ5VMV
	 Qn96szYdMGiQeKri76vLJvFJZ4RujM5lK4i+sg3I=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 97B88C1A; Thu, 31 Dec 2026 04:37:59 +0800
X-QQ-mid: xmsmtpt1798663079the48vo5p
Message-ID: <tencent_4EA933621ED3852D8B54ECFB4843B80AD605@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+VfVO4Tym1LafWKf/0Hid7O3OPedh9cLXsLbOgl5KijVdGR59kL
	 fgmU0cNBCGUSQbIQEl2Oj+yo5iAyl5u0Wati4e+F0eGyNH/xi5uPPbZTPMZgZWG+s85v75vBD4XP
	 +inIMzfVtY/ijC1EIPFn3MxNqOCAon8YGWkB/OChFWqtQLP9w/dGc49Ci+6It7nf5zY2yVmtXESh
	 uhKJOpUbu3N+sJxCPLj1GROHIAue3UHrzAnX62kJ/ReZ2O0bvNzq/333WdSRv11g/0VTFp521qyM
	 ITnirKZoK1OeKeuUk/80BzVHAIET6AJENKIabFXKRt667blXIJDDi4YXz3SvetU+zRbipVWft0K6
	 eaMUc+N12JVg/jDyvgxzFoUizEZHxa2Syzy9Mn0BOw//FeMsyqCkgla7C9kpvud8Tgm48iVYSXqX
	 rKTBhliNzuL2zTsEImdG7Wj8Hr+j94NhUJnRgvBtClDeOzydMeq9uas+djs368JkpBxn7Xhnm+EH
	 kqqqBj57RKJ4REDWV5mFewVG2OhLbUIk0hiV/ziQJzcGqZ4pgNI6o/TREwvHT1eZXYlMRZGgsMzg
	 ADAHmWeFR0opetPwQUvbFIHZFEKsxN/o37vvg3XoZiAgkBQkDKk7kCKwzy6+nPgmQKDsVofrdJrs
	 eTET5rjRulFZtf/g7YNxt5k2wyR2mX3h6kK9q++KhsPLS+NhnwtgFdGjg2UGEKLP104bICV8WxM0
	 hqv4v74r4bPG4ZGX2TiQ+7PrChfxK5qT5I+6VQoUM4WzrCPEzojWZXh7QjCTJ0qED3EEPARoXIFI
	 yPFOwyU2JR6yBkj+N2TC96+I1yFCFMQY6i9ZhkpUl5FKZU0JZZ2FrJ9dchQFg58wkk41okF+OSQw
	 Zz5AGw6LhMDtUNLt6vY089m8A1P0Rxm2+B/q8hBhf43kOPat08hIw2YYP91pdZUeHnA13VoeiRV2
	 R5+SIrjSKqVga8Lmmq6Umdo2wOrFVw1Jvpgrzk1axqa7X1efGI892biSBRi1NrB5v8bj/DuRdwhb
	 aHyLFJ7VCc4hbZl89ZHpcnUbOS/hK+HQS3ostc/xNojTXWIg2r3ZgDs7bMrwwUfN4bPOkgAvTiwP
	 CGGmKtCBPJGHJOlfAiKsQFMgP27sSUWT/Pu7Yq
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
Date: Thu, 31 Dec 2026 04:37:59 +0800
X-OQ-MSGID: <f9acf70b9f626a5aa75eed72d19d3c63@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Yan <andyshrk@163.com>,
 devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v3 4/5] arm64: dts: rockchip: Enable USB-C sink role on Cool Pi CM5 GenBook
In-Reply-To: <tencent_CE727716CC93B94C65F98B991DB90A1BC00A@qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
 <20261226-b4-coolpi-genbook-dts-v3-4-b3988bb49215@vip.qq.com>
 <sashiko-outbox-288658@kernel.org>
 <tencent_CE727716CC93B94C65F98B991DB90A1BC00A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_123811_602965_91C749FD 
X-CRM114-Status: UNSURE (   7.47  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof, Heiko,

Quick correction on my previous reply regarding pd-revision for
patch 4/5: I borrowed the 01 02 version bytes in that earlier proposal
from a board with a different controller.

Page 12 of the Hynetek HUSB311 datasheet, Rev. 2.2 [1], lists these
read-only defaults for USBPD_REV_VER:

  0x08  USBPD_VER  0x11   Version 1.1
  0x09  USBPD_REV  0x20   Revision 2.0

In the binding's byte order that gives:

  pd-revision = /bits/ 8 <0x02 0x00 0x01 0x01>;

The GenBook V20 schematic lists HUSB311/FUSB302BMPX at U41. I have not
verified the fitted part against the production BOM or read those
registers directly on this board, so the datasheet defaults alone
cannot confirm the compliance level of the assembled port.

There is also a separate display bug in tcpm.c (minor is placed in the
low nibble while the Type-C/PD class code displays the high nibble), so
a local sysfs version of 1.0 cannot settle this either.

Would you prefer 02 00 01 01 based on the documented HUSB311 defaults,
or 02 00 00 00 to leave the version unspecified pending board-vendor
confirmation? I will wait for your guidance before preparing v4.

[1] https://www.hynetek.com/uploadfiles/site/219/news/d40a93a7-ce16-42d4-bee6-8e782a1fb480.pdf#page=12

Thanks,
Ruiqi


