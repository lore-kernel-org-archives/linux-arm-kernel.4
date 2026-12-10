Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD31606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ivDOwRMC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5zS4pId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=; b=ivDOwRMCOqIuM4
	b/autJ4Bf6+9D62deBryCBVmA+XYCd2VNFDbOzeV4cG2uJ8vo+8Hs03J+zKTwgXAZHKya2mjvMv2t
	4gIVURUA8DWiCMBXQQQ4Rk9vp7vof+f27SZfJ0vQ8TojGwKs6gerfpiNhLx30lJZ07JBKsBDS+OkD
	GO4xxlKZtiPC/G9+b2400nHtB68JX1WwyCG1p5Eo7m0rnde7QJMMYN2m8RdjrQ1I0H4u6UtjMeDHY
	N3odVyYwySUVx6IRqv+mKg/Xa6wLE4Z+LTI32kfhFl2Wvl4VjXxD6he9uQR7iMCH+GtgAHUg4GyXm
	JXDrEDPrB1rrGXQ5NV3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsE-0000000FAYo-1jM8;
	Thu, 10 Dec 2026 13:07:50 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsB-0000000FAWc-0xEA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:07:48 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1339993f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908065; x=1797512865; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
        b=x5zS4pId7PxFlRNWidbVHmaQunuugoE/RKfUo8c8NRbfSmLdC+UKlV+eqaZ66w5/Ky
         E22SmbywnPGw1dD0opqFv7eiY0HEaIUSJS68jtnvEnYc8RLlRfjHXUPyql9oP9pNmF+m
         rscG8+wZfauyHta5Exxf0zMkEyB4co+gnP25lsMJk6FiqXea1jRysACX+lMkcjgnwckD
         pdU+RB8QGcUUKey9mTfwynnbHa9b3eM2Mf1LJtmVf16c2bgXMLPPudlkuAFR/s+f2T7b
         VpYaHvWYBZhC8+Lj08/T6+rEmf8KyHGY6gp0Obe9daaPeYgD1oDQlP5dnSG8p+AwR0xR
         O2WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908065; x=1797512865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QU195JEaTcRLXJEtiEKjn6k46ABlXVlXDKg6/5slyWY=;
        b=C1LNQJwnZi8xezhTRMrhIKJ8b9n1y6rkKFdmmtWVGABmVJVgHLICCvRCzKvXZwsZyE
         wOY2rs47VyRuhOun+MknH3kvR3piDBQ4SvuURB5Nx/qiyVRPyyWBT0zIA1/OkLtv88pt
         AFtbbJfQD4yf4s/5q0OUc3XpZACVWyfQ/yBFGIkBRWeHglMmAeuhu1po6u8XS/vzUscR
         eeddB3G0dVJsD7kGKj8Dyy+MDX3gXVzNM5VdH2zQQl5bIiimwKwz+J0Sms7GKYSh3vgV
         IiKkY7JGKXV5suxlHH6z+tDuV1q4RZ3+tskkCQaezHT9O3jutZW8Puvyav+Kc3gGsY7J
         33cA==
X-Forwarded-Encrypted: i=1; AL+hErFwDKq005h0vJdOe6bMop/YkXscDF6pg5Dp6D6/qqJ8PCBs30oL6Jk6obRiCb++wPsQsNUlTopEwNRakOQbiru0@lists.infradead.org
X-Gm-Message-State: AB4q+uFc0v62XDIj5DbvcVenA2fmS5+ZEZVVOFvLnlqxjer1Gg4Azp11
	7nmPBkuZMKJk1AdwHBRcfox7OHwKjwPNq+JKQk0Eb2+0v+wUV+dfxeoi
X-Gm-Gg: AZFdTZe8i5eUqo/2qqVlF1f4wQCqKQkPmWS5mVzl3hykvoHPvBwXPV87gypp7J3s5e2
	hZJklDI9uFmD9gApovQT34iSqo7sI4lIInBFA9SMApVr1gACFR1OtCJQMgTrGO1MatykSSGdVRQ
	BdaZaR+RSGRkH1eLqlncDw7Yz9I/E3isJfVA4fvLWsjOBH+SPX+z4QwgSZETYCQC3052SLrHsKq
	qAgEBypGO4KJj/nJl/m5mrlMFrJH3ruqUNdgrcg6+rOmrAy5/SQ+0SkadF99tQR21V/Wt3nRKel
	9wZO8ZXsdgt/h4Br7UgO9ExZ82vdeqQJoAQjmPs7+KbTPvohVWXq13LMyH6x04Hdp8ul3fDyNIz
	7QVOU8s7dTraaegMxswRUp4M7obeBfe4IAkuOlqFE0qsF0/7hufd5+17CarXQtTskbeave11hvC
	fpQ6Oa/0hHnYT0XNNrDptWx8SrBm/h7sG6lLIKPptTFZiFb9Jj0EIjXIPmD1XdCjGl1crOu+DeH
	6ulxfoSDFkSoAmUJ9Y2aN3vPlEPDrRlxdfijQIRqk8Kx8Aw7oNesaOfJUXdMbI2gEa2JFFnQbKS
	7MnIEDCIHJeB3yZlWznNY4Cj/N2WYngkodWaWjy8BbobHtIHXcY=
X-Received: by 2002:a05:6000:26d0:b0:4a7:557:f96 with SMTP id ffacd0b85a97d-4e045d60485mr10848408f8f.21.1796908064599;
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13035840f8f.43.2026.12.10.05.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] ARM: dts: rockchip: Add support for RV1106 and RV1103
Date: Thu, 10 Dec 2026 14:07:41 +0100
Message-ID: <20261210130742.2028484-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165948.1280063-3-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-3-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050747_268417_4BB6DD73 
X-CRM114-Status: GOOD (  12.06  )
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

On Tue, Dec 8, 2026 at 16:59, Weihong Guan wrote:
> From: Simon Glass <sjg@chromium.org>
>
> Add support for the Rockchip RV1106 and RV1103

Tested on v7.4-rc6, on a Luckfox Pico Mini B and on the same board
used as a Pico Mini A, both booted by U-Boot from the RFC I sent
today [1].

The Mini B boots from the SPI NAND with the root on UBIFS, the Mini A
from the microSD card with the root on ext4. On both the root is read
and write and a file survives a reboot, reboot restarts the board, and
the arch timer runs from the virtual counter:

  arch_timer: cp15 timer running at 24.00MHz (virt).

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

[1] https://patchwork.ozlabs.org/project/uboot/cover/cover.1796900951.git.angelo.compagnucci@gmail.com/

