Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D49606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CIFmPgBs;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y7Hv4Tz8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=; b=CIFmPgBsMCnkoX
	5lYgUlHlimrgEgqE+KcnmvdZhbVmtS5xG9b/gPx3qA/kuasZQF98UG+qIFHNs2W8fVjkjf9DjbuUP
	f2dfIhjzDt59TpRwYe32hT/F/+txHZIRDpBx6RDDwoZI1EE0LdGl39roS0Ou6OLrj3W33j3jtSCrW
	17NZQei/jircYLWQ8GtvHA6dHDl07BCL9Kt+4uzeV39cPKEaDQQAXPDEI6I44WZ0Txu5AOHaLfYJn
	7e7FR0lp/2FPxPrcdYsKPnd34FP33ICF6JjvokhWCv+uK0ZxmY4nTCLJ6zN5tBLtEeTJp0UMz3Dkh
	Lj0G7Hk56X8plvjorPhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtg-00000003mx4-3tqK;
	Mon, 30 Nov 2026 08:38:05 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtC-00000003mi1-2A9Q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:37:36 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso125555455e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027853; x=1796632653; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=;
        b=Y7Hv4Tz8kWY4kzhHHrbkiMWjc6KYHMnV0MYrNvTHcVbQ9KKiiyE+lb+rIMB+V3Icss
         hoHYBwvDAzr1tnlk+lFwQdlsq5IDGFIvk0+/xJ0SL7AetHCL5kxssfHyYh1VFOlNiijX
         +yu7XFHwsSJDK2+N2+jNMVfKSWzzpTxy7Be8LGuJwKnxK6Oq29YNVzJF5QbaEGmFQG45
         kFzKs3j8IWjOSS+1PS7hQULsO7vADDmai6GXS2tDmQR2xSOF3Bz+ItYuHR9cYnmfvcGy
         as7DodFkwK0/+mOzuPZuNnlKGsGVLZt99dUx0DwfEOsNmtir/XvqavmNw5r4w6KQ2e9z
         9OwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027853; x=1796632653;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=;
        b=ZfEA7xDLR1yPnjHSZ+CK0s4Gl3g/7V9RTJg1mgI0VvsZm7Gnr0Wb0xCEwpMb46ZEN3
         HGQSAooBLKMUzFb+3gQMLrAc8s87pzFXXdXg9RMEKqtRoRcMamlY4oVuhSp5GvekeJDJ
         iSiHWd1S56N91cPxM96gQwYunfw2dKlTYFN9SShbUGlDEGTOL8p7tn7w4kqfaqj7B/3R
         e26402aQ4ogRKTdl0njGZion6QavWOh4J84muW3mlJzr513FPROlpXg2jQbudZyCQY3C
         Ps+BSHCtX/eX3khyO08cFrsAiXd2CldXAkNgLrm2JG6CLK/rio4GE08PZqdYBnw0Uy0n
         uI9g==
X-Gm-Message-State: APuU4Z853liIUAlWAqwkgsdBHJeAqgAYuru2UPPn5DoeGCzogqh1BSWR
	gb3jzzTbnrEjMDYcujexerte3K4o7ZbIHqmfWIz6YQiw5ZEvrvHoTFOAKSJeTBfOoT0=
X-Gm-Gg: AZFdTZf1PESv/zOI+CT5nYl4mJ3xsj9m0/1020Nijw+8N0o3g+0iZe9cxS5AD95vXjW
	IeECOIPks4wW0uoXXfWLOXLiOxh71ppkpj/+AcAT8uBHLAh47Hhav4gBUQLb/gCQgjQjZ7kDuoJ
	YDvT84uCRmmJRmT0W++rTVSxanwqR+TZBNqftmsIRgZ5H9hxIpuxUsmNg0T0ejG+EsDXicbwB8C
	U0NG31PDTBRp49CeBti6CAKVIgQtWfvR6IpFb8J0SIhcNMkyOkRL89ScFHDclkRtM3DL8s4y3VS
	xH2F+ec8Kzpekhjk02WVcottPVzYGls9i959Marf6lNQ4NEoaL9EQ9S3xftN3j+ihkpLF8XRIe4
	UIgBhKGc3R7eagkMXDtIAXTOea8nSmvWbQ+RgOQ6/7KWJr6r+RQV0bNqvoqWqLZTmd4OyQxn4ER
	Q5ITSgHmn8W1YYu/Z7WtnbU304mhcIWa2t/ZqAbkdv+tkorLGw4hG8NTrILYRga+dZIz/4PZIKB
	PgoEHw38zaRN0DBLPKqIClx2LgyzHDRkZW+zFQCdn7khBQMt9furo7UUr70mvGfqCT54v8ELlyy
	EfMcyEasXwplIjSjedMqZUFY+Xws3W+iq6xDZfS5dc6Kp3TBsVg=
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr623242315e9.17.1796027852412;
        Mon, 30 Nov 2026 00:37:32 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:32 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261115-fix-amlogic-dt-warnings-v1-0-94cbd67a32ea@aliel.fr>
References: <20261115-fix-amlogic-dt-warnings-v1-0-94cbd67a32ea@aliel.fr>
Subject: Re: [PATCH 0/7] arm64: dts: amlogic: Fix dtc warnings with W=1
Message-Id: <179602785175.1116420.5528391923522070528.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003734_562907_60419117 
X-CRM114-Status: GOOD (  12.40  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sun, 15 Nov 2026 23:29:35 +0100, Ronald Claveau wrote:
> Building the Amlogic device trees with W=1 CHECK_DTBS=y currently
> produces several dtc warnings, all related to the same pattern:
> 
>   Warning (unit_address_vs_reg): /soc/bus@.../pinctrl@XXXX: node has a
>   unit name, but no reg or ranges property
>   Warning (simple_bus_reg): /soc/bus@.../pinctrl@XXXX: missing or
>   empty reg/ranges property
> 
> [...]

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/7] arm64: dts: amlogic: t7: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/f7c15fc6fd1b1c94e5b630370f8b3e455c02d73c
[2/7] arm64: dts: amlogic: a1: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/b58460636df64bce0f3399dc850ef11c08b4a992
[3/7] arm64: dts: amlogic: axg: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/d962a72b3044d280a0480567d5718d9003f04c62
[4/7] arm64: dts: amlogic: g12: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/fc16919c6e026f2c69e6f34e5701ea1b7ef6b3ef
[5/7] arm64: dts: amlogic: gxbb: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/f5accb7e7479d65febe73448cb83268338ec91d6
[6/7] arm64: dts: amlogic: gxl: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/93f91aba164f8aed3ad07e5b0a516844c56f1fe5
[7/7] arm64: dts: amlogic: s4: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/d236b5fecb4d667b656191144a30f349cd38b7ea

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil


