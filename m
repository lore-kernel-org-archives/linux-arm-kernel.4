Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515E7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GnM0p3N3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGOqZmQo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=; b=GnM0p3N31c6XEG
	i/WK88OgiYUvhSl0MQDYfFEKjZfwXeRYm67tnEakLuX9I4H7LuxUWiSHNy271iqdthiKCYyJA8b/9
	rL334/H0SJWCT3XHH57JD3Wth6brsK2k8ZMegmYdPVHEXDa3DGpw72Zyd6oGq2fqtBThrVHqCX6Az
	aZ7YgqYuvcIqiK3ht8mYu06awCXngv8LVODkhHdubsyael27OV82lxHmTxB+6QKxmFSUEsrsNQF5d
	6hsLNhnzKpww6IYtnTVCcE69jg8C02DuBHg6PDXAPVAYfN8fsCTYZxRIOBiJMOf3Izbi8elP80Tm1
	OOVMGYtYax+xJTntm2uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzEj-00000004Gys-2fbc;
	Mon, 30 Nov 2026 11:07:57 +0000
Received: from mail-vs1-xe32.google.com ([2607:f8b0:4864:20::e32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzEg-00000004GxI-3Vd8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 11:07:56 +0000
Received: by mail-vs1-xe32.google.com with SMTP id ada2fe7eead31-7d2da166818so6182648137.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 03:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036873; x=1796641673; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
        b=UGOqZmQo4bcBfQXadQCoRqxNsgjfvwGELAffOWuQCsuXxLG6gbdHsT4JnYOIKLITL2
         kJADgbZtzZOsL2pK89fb54ti5REd7+Bqv8FgqInaVaKVqAWxF2P4b9f2fcH4gyCDnu5G
         6HqTTen4BfygzVIl1B2zWeEJU3ays1xaRX+eLsN14gP4dX4AtCRfnG1myv2nS3rK/g9U
         ks/4CjAytZniisdNqqDs4dUSpWDUn2HNddP7gpgStzMHfN5Z74BXGShNlwVYy9Y+Et8U
         Hi2AJZn/rBZBDE9cKbRVyj4r8XOz5t7EBv2/P6vJvpEvm2O7CWSG6EKBfYHhb7Y9Yehy
         Ri1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036873; x=1796641673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
        b=VCjHucxMMDPvfTmfVrGXVdDeOH7mQ57JKcGEQJW4uAdfl7n1dbr01Us4dKmWalwVLW
         bDaX9rc9Je3L8xgemXxmdm3iFYADGcTMVpUCkqwxu379wAJXD4LQ31pj+Fw8Smp/INwH
         LyBEwkUoydIMPqbMUTIbrXvfCzPmqf2SL7zJ7o2iyu8x5744GFiaFMke8f2CE5V5P+l/
         T+FstxYKkG5s5T7v8qxfmNKXjYOlZcNg8TYmxch17N6sLxKgJ5VeurqihRi5tLPu3U1c
         /2HCAplVwi6QdycY2Rtcmp2MDQ8zndKx7NEw7PrVCj/yi7aSpBF35lLi8USVViPM7ZnO
         g3aw==
X-Forwarded-Encrypted: i=1; AL+hErH+SY924bOQ9Z6ENa/ewcFmu31gbV9eMGNedXM8dg8qgTa+rdpvcywxLUfmJb+p/P6Vbe1Wfa6XUcTpBVlbH/f+@lists.infradead.org
X-Gm-Message-State: APuU4Z/1pV9eFAWtwa6fahNfZxQgdRJyY4ayY61hZHTRqnI1Yw2hnBDv
	4ke/6dloJsxGkluNPcH2mtWYzcCoxTNt0/Sj8tP2VUyPqG6iyI5TpY+Z
X-Gm-Gg: AZFdTZfQLUP5qp9J7Al1SGkpuK106d46lb0CyU/Y6GTHKNLT1kx4gIh5eMmnPiHZE+n
	lKUpYzgSKUzNuDrxsEguQ4BcM1pN+QtRKOkMCPxYC5ntci5yFZ+5Qm6OJrnQLk3RMNxFWdVMLrl
	yg+h8IJkuA2CPGVKkF8oxF7mF3uCmuTAeaUKV6orKYP8Dq40O0C5lzlCTaqMxUYUYoe3efnDHb4
	DH5nHPbMg9PFqv8uWcF3JAS83DqytSjFY24s74Znlj6u/EvrwcI8Vvz0OgG245enCSPQyGiHdzu
	sGXH6zUPhsPJyWurCjnjqKmPS+SfkCMfe4GSKgsKApIqNdXqGODT2rfSA+0UDu+fCurScGd7aeL
	SLu6L2+I//w60UiG0mVFmObVap6qRwRgys055IuFlG0YJayrJxhh/uEMKwbMlR8JiyZSLBccJ8u
	5FzfRFRLrPS+IPB3neJq03GE7IVYObvabGS/DihmWetpjlri5mV1fpiDki+3aM8YACaiciDq6V7
	D3o71AM82cAvrYHJZ7frKYNs5C48XygB4ohaxURB0f9YMWM54KbORE/Ipuk65mq0oXy1kqF4PDE
	LCaqCYPKl9qv9IVF06L58mBe330Q151LoFo7vE5kph0J6YXTLqLABTiBOldVdP8Q2V/SD2iaTRi
	onluJs0G08FWZghe9maaCz4eE8vzI0eIhuuZPniMOvs+6xLhpv02cZT/BbpPLWb+xM8DQYw==
X-Received: by 2002:a05:6102:604b:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7d7395adfc6mr17214431137.22.1796036872818;
        Mon, 30 Nov 2026 03:07:52 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d784b3sm33583930137.2.2026.11.30.03.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:07:52 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
Date: Mon, 30 Nov 2026 08:07:35 -0300
Message-ID: <20261130110735.44699-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127-a733-dt-v6-03-reply@gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com> <sashiko-outbox-236169@kernel.org> <20261127-a733-dt-v6-03-reply@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030754_882741_AAFA8FC9 
X-CRM114-Status: GOOD (  11.35  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enzo,

On Fri, 27 Nov 2026 13:07:20 -0500, Enzo Adriano <enzo.adriano.code@gmail.com> wrote:
> Vinicius, could you check VCC-PM on the A7Z schematic? &r_pio uses
> reg_aldo1 for vcc-pm-supply, while cldo1 is named "vcc-pm-lpddr". I
> will carry whichever fix you confirm in v7, with a note.

I checked sheet 7 of the A7Z v1.10, v1.11 and v2.00 schematics. The
connection is the same in all three. The SoC's VCC-PM pin connects to
VCC-PL (ALDO1, 3.3 V) through RA13 (0R). The alternative path to the
VCC-PM net goes through RA11, marked NC/0R. The Port M signals are
labelled PM3_3V3 through PM5_3V3.

So I'd keep vcc-pm-supply = <&reg_aldo1>. On my v1.11 board, I
measured continuity across RA13 and confirmed that RA11 isn't
populated. ALDO1 was also held enabled by the pinctrl vcc-pm consumer.

The "vcc-pm-lpddr" name for CLDO1 is confusing here. I'd rename it
to "vcc18-lpddr", as on the A7A, without changing the supply.

> Also, is no-1-8-v on &mmc0 fine with you?

The A7Z &mmc0 node in v6 4/5 doesn't have no-1-8-v, vqmmc-supply or
max-frequency. I'd leave it that way.

On my v1.11 board, with the v5 dtsi and my A7Z DTS candidate, MMC0
ran at 3.3 V and 50 MHz, with no 1.8 V switch attempt in dmesg.
I haven't booted the v6 DTB on the A7Z yet.

Thanks,
Vinicius

