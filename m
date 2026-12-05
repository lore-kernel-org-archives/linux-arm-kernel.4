Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0A1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2JQmgKV8;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Vkemc4xI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=; b=2JQmgKV8wTVbryg18XiAGM0pRA
	Tp19ut0ZP13XO8MjUpLkps+G7k1XDOztphqOV8ExQzA+6KINJGDGITcHUtPUBULahAsk6Kjx/OzWd
	eGGhVI+a6kGqmuYr3DKBwndhPptb3WpIcpysEiL3JP+9xxvyeejNHa8xiqruvg3IsitFZVcUo/PfS
	5/l4OlgWhRDshj1cSZcNJsOD8U9nyxvD6nMjOa2s41N4gaMEpeSib4glt8Qm33ZrRLEeck0gNmfM+
	Wloe4fyy7on4/gsk6nskqQiCezSitpYBZ8h17/X8QU9pQX/lKlQdYYCRnrIP0MB3bgGQ7eqT+b15L
	fclEnP3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlTg-00000002Ckl-3IjZ;
	Sat, 05 Dec 2026 08:50:44 +0000
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlTc-00000002Ck0-3SzW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:50:43 +0000
Received: by mail-pj2-x05.google.com with SMTP id d9443c01a7336-2f066a193bbso13450285ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796460639; x=1797065439; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=;
        b=Vkemc4xIw0Gc5qk1R8+iUgMPdxhRbmq+exOPwfTWk0utLXjThHDkvt6Rg5inYxIILF
         Y+bonMHZ2BRXuoI/2WgsZhRBwfIi3HrrDx2yBLm4ZbnfScaK9JWSd4dQaJFc5+d6sh1w
         eYL+fQtRWqGVT+4aTUFlNvpCJ5fzOm8VSZi7ekwZXYIioz916UEt86FZzbQYF2cWbXnx
         fuTWBOw6hrqJxVD1XqsYLxmsEK+NE+GbnGfLH/AD75bK6yGGs4w4UXFUsnQ/0s4CAxvX
         VFj8N9LaaYG/5KxBXEoVFqEw8cTQYFwPuJ+JCBk02IzfvdH8SCfpq25HuCIXizdRiwyi
         wVvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460639; x=1797065439;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vp2qRCtASODkO2wtXC/T0DEWryL3HP902aAnDRC//dU=;
        b=sYA9uuH36cEoZADbcYiwWc0CcSpicmbMj19O3YjJwZY5obEv33DPPOHL3/XNuuR0B8
         v5CqfR7/h4A62ZLGSJ9SfxCE/TvvmDEBjZiyhJNQh0ecpsR/iOIA1Z+w3Iuu+DW5rReT
         IkkajFwUUdvqSDVLAJEfSxxzAbKCMBXM2g8RGGtf4ij7wPkP6NDHaOnawCweRDR8iGrD
         qNAC+fP4Ltl1Ypi8XnPt9vUC96Jg4f70lHxqpOuZwIUt6UpFL8jq+08f19Q7aB22ZL0q
         9dzX4tA77lpPnoc05l8VzXMY9qh8h6bxpt4962ht/8Z4LgvXawGcLSfnWZvVxM6648HY
         HuyQ==
X-Forwarded-Encrypted: i=1; AL+hErHOpJoleF0Y1CdKDTm4x+S5BzINKP4lJ27bp/AsXnOcRhsKN9EYMRxzvKHDQ8wRxCdN/n9qin5yLyxDKKgFlhNY@lists.infradead.org
X-Gm-Message-State: AB4q+uHMeTN+IrRTeabYcytbBxN//40hV/NKnDCSNnx9Z7IfG9KhF2OA
	4208/sVbmkdBnJI85vI1WQm4wzgJlhrmMJMWp1V+mLubxXndsQzC7v73BnJpC6mceg==
X-Gm-Gg: AZFdTZf8N36iVnQFaJKJIT1caDCMIrus4r/LTkZZyFMiqML97T1AzVCV5erT6Z24t7p
	aMqpJQi8gzJux7Q3sXSvHH7E/ZiidkVlDw5y1dVVRY1Y2g1+Y0z+Vx/+z/rgGnqs0YwJM7p0yIP
	9tZ6Mm8Fz4vgcfrsgDmpaNjAWE4rwsdtc17NtTuvf2lkklbq1qjnao44Cx6niB0aJpw9lTiMugg
	lqegSt7y/3yL3f85xjQ+p7SEQ+0Nzgoh8Ts+bEFrO1wdZGMURSL3iYwINH2zpvUxvoYVZPn6yyK
	USabXXZVMiI7tURrc3q25RjnGrsNlaA7T4XAW59bKXUCrb4PDWr+ALJGefk6CIUI0aE9hJyjGac
	i2k/cKVdx2wcPZO/0dLbPp5BIDn2VI5sdvfuWvDP24FCdGXz7BF0INmmKnE9pn6ywazq6XbHtj/
	QeA/9jZP/fI7P7pQ22cRMsKvjbAqZgEMbgW+k5MiN/MOnYWMD6d8vr63iJxnA3+4l7Ug/0XB71W
	LAdL5tUeQH9LVE22XrOjqvEw7J27Y/Js1xRbArvAkd3cCrOMu7vrgcJXviN+/MXuRwmm9fAqwId
	qlqU2faaBe8z2s+b6GZSdaVh5AUnMazQSr2D1usnwF0jY4hyCnGfXln47/vjGVbFK2xfs3elJv4
	kWXDk+eMVMbMhv547rDo=
X-Received: by 2002:a17:902:cf0d:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f1ba13413emr40913485ad.21.1796460639437;
        Sat, 05 Dec 2026 00:50:39 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm24884125ad.39.2026.12.05.00.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:50:38 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat,  5 Dec 2026 15:50:30 +0700
Message-ID: <cover.1796460469.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_005041_053502_4A78D5E2 
X-CRM114-Status: GOOD (  10.27  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC. The EMAC's trigger input takes its signal from
an HPS pin unless a bit in the System Manager selects the FPGA fabric.
Nothing in the kernel sets that bit.

Patch 1 adds a boolean device tree property for an EMAC whose trigger
is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
from it.

Tested on a Terasic DE25-Nano, where the trigger can only come from the
FPGA. External timestamp events on XGMAC cores also need a separate
series, which will follow.

I used an LLM coding assistant to help prepare these patches.

Changes in v2:
- Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
- Patch 2: note in the message that fpgaintf_en_3 was disabled during
  the test
- Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml     | 10 +++++++++
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)


base-commit: 62ae6527877e8012d85942763a8f3e9a66839e3e
-- 
2.56.1


