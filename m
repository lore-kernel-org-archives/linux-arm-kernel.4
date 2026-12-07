Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569B4606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4CHoxhmd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Atz4Y9ZN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/pfDbkUxPM0ciXAFpcx+C9j6wKqwasJ4fzWACWmtc74=; b=4CHoxhmdZC6+yQVJRkorfMeCKA
	GM4ozinvaZhrGQCCDzzbbQ5IUwCkYg6MfXFDf1/Cgv8FI6/Ol6MOoUCNZKGrW/sbgECEolxzkzMS5
	Zyl/woZ0ujyt7Sv6DewWCmu12Gj8VQvMu1pbdYEbrQ/w8oBLgaFNG80LTiXNIHw8Wvt+oOBNehWEf
	5kZMF1A3gtb0zSyN+LbxzNdvusZZlkeQkmWlJm5OCSUIJX8FTxUN3h+Oq6HqGvtQl2w7sbhh536Ui
	yLbu5ervWbmyVMMwKpnErStOasUQ5QQqOPWvLTOSrXA1eHuQuiLslzEzucz3koipFzW+RrrR4xW+B
	GTjjp36Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGY-00000007RkR-0SX2;
	Mon, 07 Dec 2026 21:29:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGS-00000007Rgc-1nGM;
	Mon, 07 Dec 2026 21:28:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C4CBD43BEB;
	Mon,  7 Dec 2026 21:28:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C18B1F00AC8;
	Mon,  7 Dec 2026 21:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678931;
	bh=/pfDbkUxPM0ciXAFpcx+C9j6wKqwasJ4fzWACWmtc74=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Atz4Y9ZNfeekRnpunFdTt6pYMcpMDQr2wFEVMy6ZAMzf5fDH4Loq0vurwfu+E0ElG
	 V6ZqFJWm/bzGF7sdSkayS0Gp0hjxL6doawT0hjeE0WPY9ecYkO1RUqLx1mZi6sTxow
	 JDjDRpzsd2E5VoAU7tE7Ger82Jqd2IfcGDHF62DhY/42o96yqxMYMIayXPY6w7rzOF
	 YDCMdVi9DulaVak0kXGTzyAw8GME1uIpNxxi8sJHujb2AvQaWePUW/URs1+qPKnKBV
	 5ABJ8D/tAW/djbcke8WQH/uni6k2dh8f3MCG+RfTiydAHleoS3Hzvq43itt8cfrFuV
	 34vXSdMaPMjEQ==
Date: Mon, 7 Dec 2026 15:28:49 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Christopher Hoover <ch@murgatroid.com>
Cc: Lukasz Luba <lukasz.luba@arm.com>, devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-rockchip@lists.infradead.org, Zhang Rui <rui.zhang@intel.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: rockchip-thermal: Add RK3308 compatible
Message-ID: <179667892941.3383528.10936235327451818338.robh@kernel.org>
References: <20261130060147.4048953-1-ch@murgatroid.com>
 <20261130060147.4048953-2-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130060147.4048953-2-ch@murgatroid.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 22:01:44 -0800, Christopher Hoover wrote:
> The RK3308 has a TSADC with two channels, compatible with the RK3328
> TSADC apart from the channel count.  It needs no GRF.
> 
> Add the rockchip,rk3308-tsadc compatible.
> 
> Signed-off-by: Christopher Hoover <ch@murgatroid.com>
> ---
>  Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


