Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25696606A697
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZJ8Q58VC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hft6aXa8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=; b=ZJ8Q58VCPYuUG5
	0JPreXto/TkzoJ6yhQnaa3wzfW9PeAH8e5TTrBqTWKFPYSBZ3tFOPTdD9Krcds469LACvPspEBUzU
	MBOpGB4pZAiOYjoqa3YmS0e355wPklTc4zDRHSY+6VUOhBGVi88B70kIkslNNco/a2IF9Em+jPNwH
	nj+zKT34jTqkZ4GHndLz69yCHHNgoFDDcG+CcVgsaIhGAfvykB3IlD11ZNG7IOqGPk4V5NaANr1cW
	l+Fn3Nm4LEp02tVAGC+yo2uuTepS9WdR3u7py+kz5prcCC97/x2RpEjOic8gd76OpVvq50N+swrIw
	yWLGuO1gnTbMpy7GoWyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0T2-00000006QXU-0EWR;
	Mon, 14 Dec 2026 07:27:28 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Sy-00000006QWo-1F0w
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:27:27 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c559930c761so406375266b.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233241; x=1797838041; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
        b=hft6aXa82ecLHKw8As1etann8Ii8AQv2srA3X7+cZilHlWJw970Ch5Npve07mIXGJF
         HriWAzy9C4RFuGpQzGqUWb+PSYzJ0NRN9L9b87giZxsLkg4QtH5CYX8g50frwnDq9uq4
         BVOzn2QhdaDnhsFq+l9DE3GnWgjQgxNRa//xxEUFaLU1cSVhyO78upVZciJAaAOeDJYs
         6NiKOJL4TW+7DCGFYgkofLnwaniVGhzdmEzL+cQtgjGRxihkUQJQdCvSoOu6aiz9WbdY
         DAsyy06a5Nq4VSvvghUw/myB4QvyftYmjujlsh9PB9fZfsC9iSW6ru1PqzsevEVz0efx
         eBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233241; x=1797838041;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6cOpvmRoakCEb5g5rUihXBJuVlCBC7SrWXrsTz+kZpA=;
        b=AbdmX3pTW70mCK4iISC9gh2F2KkBB+3SrEVo3E/McpRhKoM50STnTMTo7H7VHkm5LD
         JFdeAvKWxsM4/oeDzT1nMdDi0IJFq3l+z5CDMbGlHbGjeUGV2stCU93hnoE3B5tBuAY7
         K6LuFkF3ZZh2gWjRlZT63k3v3YmGznt5yop13ZUPInT4dJay5N+i04mOhTCljRpORwCV
         lhL9k7VR2pQP0N3M1QK1JFJ3nJBh15LFEXvpMaKC3YUc79WBkx3I7olo6+jwn8zOfEV+
         dVVFPHduqSrSgumh+iYeQNFK2wrktAO6hmbqWx5tm5nwokOftYqFNGeNtML+2UxLBptT
         JrMQ==
X-Forwarded-Encrypted: i=1; AL+hErHB3YCIKA4NqfCaD0YKrWAljizavU4KzUA6ZHw8LLtFteWDnwpDRBEpvjGAVsw6X2ls5qRumWj4ubLAC/AQn0bH@lists.infradead.org
X-Gm-Message-State: AB4q+uHZGv5KS2Uv0ldZXcIITZr1jtZN1BlPa7+bZPx4SuMCjbj6k5OM
	j1J3urJvPiqDTUwMFnCD3lbQvxiatAmbf3DaynkE46Z6BQtXd4HXn8jZ
X-Gm-Gg: AZFdTZd20kDFKXyqo5ADwXsIDrK4cPoO9gyOhi7be1igX6a/v+FhoYX+sUhaXbuDBhQ
	bvHXchyBCUeH0gKvLVbqla5Fbp9148qHwJdIPd1lRVpQrKF6E7kIEt/sc7qKt1ckCcKSHfWFwub
	dNr9bQPOu5cmHXHMIrUwUACnT7jG3DJYAibls5xgNyz433QVKZMPUsVYlnnA7CS31gNwRB9bavR
	sjExPFdh4PjFP9+yyccJ9Ce+lST5QCHiePXNn3928w0ADtc1kPaUptDkz4sAPpXNtU4vzZWJVrM
	jo5h+o/ZHLZ2LzAGJIi0AzXHMEJPHI4PC5IpjTnlV1dheiA2ornXjBedYVc9qvHuFMesJeq5vrV
	qMEfoj4iLaEQ1SB3Mq95fPyoHgM1d+KfGGQkJLG5AwzSLDIYr+8qpSgqQzPgfQ8CHMJj7FxgQbN
	7vGws3e5m5qjG6Qg3BFY0jznHe9ZjxaUU5EaeDwysR4M3FM3m2aSDBRWJWSchR6EHlefq9t14mH
	PVesEIWVQPCC/3xj82LtSt20sEi7iJ9SxTG92mfvQVNUkIRzTd3psdFUss04Ux11r4sOYWsuUmx
	a+VKxAXKmIQ4PcU6puQ7xZpCYvE=
X-Received: by 2002:a17:907:96ab:b0:c49:b393:f1ab with SMTP id a640c23a62f3a-c55f3869a74mr301052866b.30.1797233241238;
        Sun, 13 Dec 2026 23:27:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601807377sm142505466b.78.2026.12.13.23.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:20 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:16 +0100
Message-ID: <20261214072718.2754386-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_232724_374047_A9FF260B 
X-CRM114-Status: GOOD (  18.49  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie,

On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> I have something similar, but completely clean room, not sure if
> disassembly is going to be a problem.

It is not a two-team clean room. I read the disassembly of wl.ko and
compared with register dumps of the running vendor driver. I did not
use vendor source code. If this is a problem for upstream, I want to
know it early, so maintainers please say so.

> Very big patch, recommend splitting it into:
>
> 1. pmb support
> 2. bcma support
> 3. small wifi driver.

Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
binding), and the driver as RFC with the DT nodes.

> - I have set of patches in
> https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869

I looked at them. We fix the same three things (revision >= 128, slave
port at 0, window translation), only the code is different. Mine also
resets the second master wrapper and pulses FGC for d11 rev 128-132,
the 802.11 core needs both here. Two bcma series for the same fix make
no sense. Do you plan to send yours to wireless-next soon? Then I can
rebase on yours and send only the wrapper and FGC parts on top.
Otherwise I send mine and Cc you. Which way do you prefer?

For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
so I keep the mainline one unless the pmdomain people want something
else.

> Naming wise, it doesn't use brcmutil and the structure looks very
> b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> change the name to b67 like b43?

Fine with me, I have no strong opinion. I keep brcmax for v2 and
rename/move it when Arend or Johannes say where it should go.

Thanks,
Wadim

