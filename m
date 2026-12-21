Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3B0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 22:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tb9VR1i3;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=O9QOe/g1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=; b=Tb9VR1i3EKrL3z
	0wBKqSg90TCfuZQ+KzOdGW3TkCJcMCoNFeleMGnYhra6wcSuc6sYRslYDXtxWZqC+CVSBgs3Sn9MZ
	HDqfqFyMdEBGTdRc6zfJVTEvEQgcO9nMgNF/+FtvVcYQ+7tn8ZcNO5NxCXheGW8pSSw6aaytjilM5
	Q4HCjopR5BtfUseO1vdCK96V2a3N/sZ+RAUlp4D/HNeFJub7tOhN8eTudG1iqDgzJiZ+1wrOpBICW
	Rkl5ZZVmcYxaJimTc/8Z7N7gXwhBY98EoCwdC/vOyvEqhZWgQbb6GvMFjyLHeUjgB4y9ma2jvOzsZ
	ynfiLprxVxHkB1P7xjVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmDt-00000009JkQ-3IQs;
	Mon, 21 Dec 2026 22:51:17 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmDm-00000009Jia-40xA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 22:51:12 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ef905a6745so84152f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 14:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893469; x=1798498269; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
        b=O9QOe/g12VejMj9U7NVC9qr5fSN+lFabI4akZYq2npsHFhHIWoS7WZywiw+eUlX3x0
         KcVZZy1L5fIqNmDQxFnPXWx3Z9oHIuB8w/xA3DLNUvw7w/Q0oFsY7DpyqWwGZkkEyVzQ
         DZWOQchBbQ0txjBu6akrtuJv89JE5EUqBHsvMhIF8nCEMJ0r9poFinzNJ2sDThjVeYvy
         3Md3IDt75hK5wfJ8ity+k8n3Y84DM30MdbIYK4WqDU2Y08udxG+NDvgXb6ydfrHn4b0R
         gWPMiIv+slkrOl4CqMkFohtuqLcIbnMfNwU01nkKJ3OonmH0h9ubHGdwXGXuaTK5kPe3
         iPCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893469; x=1798498269;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6NzfxTmtOHfKQreq4LP/Ixd06L0TXF8fcBB8do9SQE=;
        b=y02eEVhLN+Rt/GfVu3tQ1eIGhKwV7nFUkwsqwCpCTU789BoOteLsEExNiyoA0beSZE
         H8t4Jix89wu7XfUQlnSZYkmDYzq2Zgsp+869NF32d7AmSjKPniSkBM/C1A2R8/ru7B24
         Ac6xTAtn8bynNXaUpx6YK3wlklwHAUOig80TNPejCnugeIs4ZqtYX9hoyQXrlsOtuic+
         sus6DE1PzHHarP+VigkNrUhD1xqUGsb7yQ5PgghVv0zt78xA1QmjcEZc9kYRFJLOa80G
         T7Q8T/6DwEyNV3MSktw+so8+ZfioI5+hVQE1+lZxX16VCX43H92MRTcVvQZyvx6jewVy
         0bGw==
X-Forwarded-Encrypted: i=1; AL+hErH5OIuyyO18gGn0xKiHHBJqvnsZUAcJRAFiKcTKYt/zyvphWKdusyZBcyyblcMJ9HTBFCcU5qp7QH+ZX71zjKaM@lists.infradead.org
X-Gm-Message-State: AB4q+uF1JdtYhDt8zEz5z3TSi5mI8nV2W/ERxlZpUWe2kbdZtNmh7rYg
	GeaL2AZsC+TVOQmHK616W5bKxVnfVYcAoisWume5A1XqOL0++YwqrlHaBcHoK49HxdY=
X-Gm-Gg: AZFdTZdl7jykX+kAyQ3lsQh7GhOT41KQWpSGzDe4nFX+I66LpgqyCido5AedhulzHrw
	NOPCJnzbHo/bwSeCInIYrTAr146kAOgDBxp6d/GK7ZKeIHyUxMoTv7+CKuJhb166zwCWk5bamjy
	6h7DzizWFQwM677bAvzJhDWxKoyH/dbGHG+NbG63x7kW6bIiU0QA8ZK71GfdrDdNG8Qx9QVkNPU
	uMPmFnuui2q5/pCRH+jRWSWk6fDw5KIJOukfE5WMuzkfm8MfSq0pLvuXKwYrXeUKHhhFGAG3/kb
	1tVoQ1vv+0jaAcus1C2OejYuD8LMUNPWVILYWq7YjFM3Jj9dRHIitr548QlXY/X//raD/pG7TlY
	Sb7aiCGtdBCSCPOm/FnZj0vXY9TVQsW+rW52tYPUFieXqKVVas1t0kGqoChOHZ/xIbjgsT3B/cr
	O/cAvjY5QwYvZTT2pubWXnvw21+advkGAuhkQzWGe0xNQOiOPkac66TC3Fj6UQMZj9QU+As+MwZ
	hoWnF6tkerg9/GBHKtuBndfWPvgStlUwDSwny6seRPnvg7AX60lrnbbkuivcyEGmfzUUSda6JUh
	RpxGCB+gK5xijdeJzwOWX3vyL/TY1IATix/yHlNXKxaD/SEnuFv6dd+vsSowrVIF+bVX
X-Received: by 2002:a05:6000:2082:b0:4f0:1ec6:fdaa with SMTP id ffacd0b85a97d-4f01ec70058mr80034f8f.37.1797893468338;
        Mon, 21 Dec 2026 14:51:08 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.2224707241935657841.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=1047;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=zhe3StB91qXXDaPyqQDLg8HlQsNzV1Rb4/gkl5Uiapk=;
 b=O6Bq2iXoy3IKha5/PXmjVTUk0FCfk89SIZSw0BQdq7inJRDR1mK3AgHiG0UNx8gib/St85Fkw
 MDn+c7ISL7AC2NqZ+RP0RnxAJIWX+i+RX4lvsd9uEhT4nYRBNGxiZ9p
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_145111_039663_29D5825E 
X-CRM114-Status: GOOD (  13.40  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Describe the host BIOS SPI flash connected to the SPI1 controller, so
> the BMC can update the host firmware.
> 
> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
> ---
>  .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
>
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> index 8eae2b91feac..3cdb90ff999a 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
> @@ -300,6 +300,25 @@ &sgpiom0 {
>  	status = "okay";
>  };
>  
> +&spi1 {
> +	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
> +		    <&pinctrl_qspi1_default>;

You're enabling QSPI but then only set the bus-width to dual SPI? Are they wired
to the BMC or not? If not, then drop this pinctrl set, set the bus-width to 4 or
explain why you can't use bus-width 4 if they're wired.

-- 
Tan Siewert <tan.siewert@9elements.com>

