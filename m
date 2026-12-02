Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04396606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FHE9h520;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AO20RmJW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=s5D2Fhcp1cwGVqmjs3lLFJp99hBIRKSK3B+6M2Wc1To=; b=FHE9h520ZgU7zDKid/eJWN3A/K
	ja3ke0gxOPCthk/tv7zrW9E+6Q0K3vqRv0zJ4cJmwkvhPSHXBXemYCoALV9JNxCm5N6O3laLPSAJ0
	uBr6V0FRD43V6y7OU7NbRep3fIVhzWrR6wqLOHzlR/DUOWaCU0ldRLPsgjd6M5KI1gF0FYky2wpv4
	KjGkB+tURAVsEysaBKxDIbNmhkeQW7o74TXiwvNgz0Grtd7mMzQpMF1ytBjsaW0TvrLJ3eQ3kLzfq
	1MASA4q0FyBtmOy7WrDMRjILGK+GMTKKppY+XoiPrBIvIjFTgIgMfQOwFo3dk4BStT0e6ssZ17fFd
	RWkuhRxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaJM-0000000A0qT-06dv;
	Wed, 02 Dec 2026 02:43:12 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaJH-0000000A0pn-2tjM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 02:43:09 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso12897694eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 18:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796179386; x=1796784186; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5D2Fhcp1cwGVqmjs3lLFJp99hBIRKSK3B+6M2Wc1To=;
        b=AO20RmJWQl9vTrPWsZKGs+CKwPQ3GQTEZK5yXcjQNZZXP8NuLGufnhaJulOSLkKb7+
         fBoLIkQL6vFpH2OTYRvUEPFK27V7aLZcegmhB4TS7EGpwlQAWChq5YMRfIPO3NH+harl
         jW9EhNfG8zXi8dfIIsXgXZIg7HHxQmbPEC3DbimDNysQKd9MKvzqG1OTAyev9Ldj2/TF
         xfur8BQVYIsYLMLqrhFQtDX+kC4+ft0ksZsPlXVyzuieCkiI9bjszrJffjIPaG4GYsKW
         iOXr/mZyw6TwgBTRILObES+Aaetv/eSwgdkGtZUg4scxRjvwdBxuusNmq1RAwP831cZ3
         i9lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179386; x=1796784186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5D2Fhcp1cwGVqmjs3lLFJp99hBIRKSK3B+6M2Wc1To=;
        b=kPiZE0sHJlwDlD2kqAeOf+G2AatOLbB2u3ZMCpXqwatY338lQsCdFRfvQIKqKtDqe5
         JtP+sUpfGj0jb59Rbb3Kdsy+qkEBOSIMsHkbp+OQCYrC2xbZ0nfh7gf2yDx6tUdg/T1v
         IfmXQJtyARD1w0GLY2lAixlV2nPqkxMxt5/aPjf0VhAdd/Tpnn14ehHGakdcIjfCtST0
         K8N18ykf6gla8BXvs8Kk1uj1x8/sswsz05FWNYOkSHJ+Vs6wTm/bs3R/Vpnum1XZ6grq
         x6wriTqER61IfBNRm8WP4S339m7/Q/u+4gFxPfgvqMjHn1o8p2iXHWK7iMtLYIi7JG1o
         HTSA==
X-Forwarded-Encrypted: i=1; AL+hErFTxoLny3VtmV4PrnlFCQisqammfKPaIQW9avYHmQugxYSruZ77nU0ucb2jZmleXBL/VdpgLuob77yIt9iXhWk4@lists.infradead.org
X-Gm-Message-State: APuU4Z/JEH/2SU1eZ1NX8Xsw3ws4B8zXgmel5zwDx46qndSQE7KLdICf
	OkW5gA15u1CWG8ShnOCsX3L4nrTFQGrDOj0DAU8gpiXajBTXXgzWbpWB53AxU3mLmg==
X-Gm-Gg: AZFdTZcJz/WFWIkCZQyb7MrZdXtO6JoLKVb2dR87ggkZXBWYOAav+TKMCelJKR+91D3
	NfaWKBwLla8kcPaaKjU31CPK+lj3a+lVcs3rJtPJW9X/Kdd57NGvsvJlnJZJSrf0eh0FX3vCf5k
	1696Q+wZF8TQQ3AF9eHWa3PDt9bHbbSpWRk/JJX9GYLn16r5Dhau6A2tNKaolDy+61tI9e40W0m
	RK0RBga3H0EAGOEkoZyAMO/wwPXwKq6VFOcj5WlwpkS6EJNY7fvUhTQwnZpVGBHq03BCHowjU6Z
	/azwTEdcyoPsLZTS0NdHDynq9E8ELob9Ig7AqB4iro2hpZ7Mp4EO8iWKbxzsr2enYLUxLyjiO8k
	Wp1/IVDrk38x2eTlL0ANcesNiq5hvg7uvM7ZdZOBK0N0ezADIIpz0Q77RxMTuaiJT4utlqwi7+c
	x6fevjIuSqESGZzaaQhxQDqfJ6XuMHs1+Wli7X/s1K88E4qpna/vgLQnSpEOfqnWwX5OUTvr0Eg
	eNCpX0PYg47DF+pU14oSJWbGI08C4SD+SAgs55Yg6Y2I2/gTJ3Aj5H2+lb4cvrPQC/Ac76CJVrb
	sMNDjEmpjTHancSfHH4p42E/2YxV3O0zfGbO0intOD/21GtTQU9++5/lUibMJ9p6XGf0osO5mf0
	FmshDI+jah4nwKI/gLw==
X-Received: by 2002:a05:693c:69c7:b0:386:b745:ac60 with SMTP id 5a478bee46e88-386b745b019mr25562495eec.18.1796179386419;
        Tue, 01 Dec 2026 18:43:06 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm100925531eec.8.2026.12.01.18.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:05 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Rahul Sharma <r-sharma3@ti.com>,
	Robert Nelson <robertcnelson@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v3 0/3] net: ethernet: ti: am65-cpts: add PTP_SYS_OFFSET_PRECISE support
Date: Wed,  2 Dec 2026 09:42:55 +0700
Message-ID: <cover.1796179313.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_184307_827678_4CDAF725 
X-CRM114-Status: GOOD (  21.44  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds PTP_SYS_OFFSET_PRECISE to the CPTS driver for TI K3
SoCs. This brings a similar hardware-supported level of precision to the
transfer of time from the PHC to the system clock as already exists for
the transfer of time into the PHC, whether over the network using
hardware timestamping of packets, or from a GNSS receiver using hardware
timestamping of its PPS signal.

The system counter of these SoCs, the Global Timebase Counter (GTC), can
export one of its bits on a push event output. The Time Sync Router can
route that output to a CPTS hardware timestamp input. The CPTS then
timestamps edges that fall at known counter values, so each timestamp
gives an exact pair of PHC time and system counter value. This is
similar to the PCIe PTM integration on these SoCs, where a selected bit
of the PTM timer drives a push input of the PCIe CPTS.

Patch 1 adds a ti,gtc-push property to the CPTS binding, which names
the syscon for the GTC register frame that selects the bit [2] and the
CPTS input. Patch 2 makes the driver wait after each pop from the CPTS
event FIFO, as the TRM requires; patch 3 relies on this. Patch 3
implements getcrosststamp.

The series does not set up the Time Sync Router. Mainline has no binding
for it on the J722S, so for now a board overlay sets the route, as it
does for ti,pps. With Rahul Sharma's proposed binding for the router
[1], the CPTS node could select the route itself. ti,gtc-push would stay
the same.

Tested on a BeagleY-AI (AM67A / J722S), a BeagleBone AI-64 (TDA4VM /
J721E) and a BeaglePlay (AM625).

With this series, phc2sys steering the system clock from a free-running
PHC sees an offset that never varies by more than 1ns, whether idle or
under memory load. Since the PHC and the system counter run from the
same oscillator, this is the noise of PTP_SYS_OFFSET_PRECISE itself.
Without this series, phc2sys falls back to PTP_SYS_OFFSET_EXTENDED and
the offset has a standard deviation of 2.5 to 10ns when idle and 22 to
31ns under load, with excursions of up to 200ns.

When the PHC is disciplined (by ptp4l or ts2phc, to within 4 to 7ns rms
of its reference), the offset seen by phc2sys with this series has a
standard deviation of 2 to 5ns, whether idle or under memory load.
Without this series, it has a standard deviation of 5 to 12ns when idle
and 22 to 29ns under load, again with excursions of up to 200ns.

PTP_SYS_OFFSET_PRECISE has a fixed bias, the capture delay of the push
event through the Time Sync Router and the CPTS input (about 11ns, plus
an undocumented delay in the GTC), which did not measurably change under
any load or CPU clock. This series does not correct for this bias. The
driver similarly does not correct for timestamping delay on extts
inputs, nor for ingress/egress latency in hardware timestamping of
packets. It turns out that the bias in PTP_SYS_OFFSET_PRECISE and the
delay in extts timestamping largely cancel each other out. The offset of
PTP_SYS_OFFSET_EXTENDED relative to PTP_SYS_OFFSET_PRECISE is about
-50ns when idle, and moves by up to 40ns with memory load and by up to
60ns with CPU clock frequency.

The implementation was also stress tested by using ntpperf to load the
CPTS (-D 0 -M at 15,000/s and -N 0 at 5,000/s). No errors or wrong pairs
were seen.

To try it on a BeagleY-AI, apply this overlay:

	// SPDX-License-Identifier: GPL-2.0-only OR MIT
	/dts-v1/;
	/plugin/;

	&{/} {
		#address-cells = <2>;
		#size-cells = <2>;

		wkup_gtc: syscon@a80000 {
			compatible = "ti,am654-gtc", "syscon";
			reg = <0x0 0xa80000 0x0 0x400>;
		};
	};

	&cbass_main {
		#address-cells = <2>;
		#size-cells = <2>;

		timesync_router: pinctrl@a40000 {
			compatible = "pinctrl-single";
			reg = <0x0 0xa40000 0x0 0x400>;
			#pinctrl-cells = <1>;
			pinctrl-single,register-width = <32>;
			pinctrl-single,function-mask = <0x000107ff>;
			pinctrl-names = "default";
			pinctrl-0 = <&gtc_push_route>;

			gtc_push_route: gtc-push-route {
				/* input 11 (GTC push event) -> output 14 (CPTS HW5_TS_PUSH) */
				pinctrl-single,pins = <0x3c 0x1000b>;
			};
		};
	};

	&{/bus@f0000/ethernet@8000000/cpts@3d000} {
		ti,gtc-push = <&wkup_gtc 4>;
	};

I used an LLM coding assistant to help prepare this series.

Changes in v3:
- Patch 1: added Rob Herring's Reviewed-by
- New patch 2: wait after each event FIFO pop, as the TRM requires
  (Sashiko, Simon Horman)
- Patch 3: dropped the arm path's own wait, now done by patch 2;
  corrected the comment on draining the FIFO (Sashiko)
- Rebased on net-next
- Link to v2: https://lore.kernel.org/all/cover.1795143925.git.jjc@jclark.com/

Changes in v2:
- Rebased on net-next
- Dropped the syscon compatible patch, applied to mfd by Lee Jones
- Made a failed ti,gtc-push lookup a warning; the probe continues
  without PTP_SYS_OFFSET_PRECISE (Rob Herring)
- Three smaller fixes to the driver, listed in patch 2
- Link to v1: https://lore.kernel.org/all/cover.1794284248.git.jjc@jclark.com/

[1] https://lore.kernel.org/all/20260828100615.1700223-1-r-sharma3@ti.com/
[2] https://lore.kernel.org/all/179511436097.97786.7515300839199702588.b4-ty@b4/

James Clark (3):
  dt-bindings: net: ti,k3-am654-cpts: add ti,gtc-push
  net: ethernet: ti: am65-cpts: wait after each event FIFO pop
  net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE

 .../bindings/net/ti,k3-am654-cpts.yaml        |  17 +
 drivers/net/ethernet/ti/am65-cpts.c           | 313 ++++++++++++++++++
 2 files changed, 330 insertions(+)


base-commit: d7f7fac1c3220a430559c6d43904e27917ae1eb0
-- 
2.56.1


