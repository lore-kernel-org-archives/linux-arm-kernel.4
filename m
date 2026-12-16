Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49DD606A680
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q04QnQh4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/MKYx18
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:CC:To:Message-ID:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=; b=q04QnQh4y147qU
	+ujg+vbZ1zMwvm2HjrzB6yfMMi40U8lFSpgND69yaRDmYqmIJmWDD3+AonfGYxNooLLwdrDPhq0yM
	2Yog17mljYW+TrI6w+sAm2JJf0q89z04FZan5Z5ZgYwheuJLY5BrOgndaBSx6b/ntyIPYLz8WjUrZ
	xhbG1xTsh5cyelPdXLJatq+tibbrhE3JRQR7LLXcS959xepF14Z652D6jYdZ9MMuBeQ/MM/Mg6L4c
	k9aNs0cam0y3s32Zz+SDCFAeoythMXXYHcMtnplrRr/LGL7AoO0IUl6w1Bk4PkTt+yPbt6KAxjmmB
	/PG3dZs35Jn/CkTwqs8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvqW-0000000F8Ax-3V4g;
	Wed, 16 Dec 2026 20:43:32 +0000
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvqU-0000000F89q-2x3a
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:43:32 +0000
Received: by mail-lj1-x235.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso671911fa.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 12:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453808; x=1798058608; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=;
        b=H/MKYx18p3Z9p4bvRb2spV9FOSrp4WG0I8HWmZmy6VtregFFkUcEwqNKOqTTLeBhPo
         DIv56rwo+4uxyrWwyxBaPp2aBY3TjBuwIm5rwMIWEr5EYUmMekie3kEVnDTC5f7lu29V
         6+Nht7WKuPmft/Q91K+M/JVSE3A+5SuPWU5SEdoWzyozh2ZXylsJnlNXHFDoVywtmYiV
         2fbJoK1Be78gQPIWFhy9XOimrKOOFEVl5Qj1tuRex1ZUisI4mHL15gUEUYpQVPb7udu9
         ImQ1iZc6hkzA1Su3HisPQ9FRJ8ufxPXi44V/gI5qUIbHpa9hD1xg1Z1opwqjh1eVyGOJ
         qRHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453808; x=1798058608;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d7TOFsg6mNSrk77dJP/twIOmXtEqP4vWo8X1S42CghU=;
        b=PFXOmfCfA7H1vLv1eOeNsFSUiK2ARNopIcFDaofolvh2bzk1gZ8IMDUo1gs5yJQxpT
         Oh6gcTc16Samcxz09H2x4leSRp9YYoHKWfaFWw4FKeCPY7a2FXL18DCXAcb/8agWAkKb
         FBZqPrPur0ED7R/eDukHkOGBcHXMiPKUoUAf6V/dNwCQwEo6U3fDKMS4pozSloqAov9f
         RBTh23M459P/EbbgVor+hbkHb9w/9chhh9GN6PETetTNnsi7bdAmmZInsjnAZtALmlEu
         Di1lBOn6lCcOEnPwVHNRhP9DTYIpITEEVYmYIM5+AYv4JqDSZxUlTLHAe5ypx2FxHBWx
         ncjQ==
X-Forwarded-Encrypted: i=1; AL+hErHhA9k0v2zjfmeIziuH3H405KBu8pG5r3af498AcSQ4xc69MMflosrkzXG6iT0MTToLnDcdZh/q3VWPHQXtbDJB@lists.infradead.org
X-Gm-Message-State: AB4q+uHkIOF6jttuJqEqihPtGuSKutadv9MhXc2sJAwQ5CtqqlWQsOEV
	uU1KRXuHs6BLEkS4vsslM2XsRDe6853ohOotOYTXoFHBQX/dppHjwMDQ
X-Gm-Gg: AZFdTZenRS+ij9j6lsPB9lwGPwbEhR0TFbsx8fSJtFj9E9V0tJdltVaivJxeja31a/f
	Mvd3u96qRv7yOyvw2itK9peNPLHypV6RSnfKyxZu4KlkjvPb8oP8bD2NDXogswtfa0qM618MBve
	CgLXkDxG6GyVGG4P8LGw6xHFAgfQ4OKmx0uO345KYeDxXLgXnNtT8VYVE4yfLXcsofsHhSr5SQW
	KbRi+SbskdrAbfUEdy5AHyh1qMYDeDwRrWlKBDEUnl1pCnydY8X84R7seed2+YmaAEkIr/OyFGc
	mQdPLzJ0ukHx5qoqI+GsApnqRjin79QjTEKvxwlZhrstgPfee0q26yaGaim2/9lf5w87G516JaU
	gH5FL3onnI2lDQzbAIRRTWmeMwbk/JBCQTOrFjcSuUfbfp5uEuWUlqzU+btMRA5HYgJ0xLzDDLV
	PKIAV/Z632ITjjjidVR9x2TUBpzWk+8Ejs6Scu66AMacbjx3e5K4opnnHXobUOmptlDoZM/wPFM
	A0k11HDyDrxPYNRyQ1KpIgb9ZTt+QR7S7/BuGaPwWk59wiOUyxg0OtnJAzvR9PnNdDvYzmE15n6
	OxfDC0vOkrfNMtPr9lWfPtmBILCOmWv+F51LCx1emT0tK6JufDAN/7n6Hg==
X-Received: by 2002:ac2:5bc7:0:b0:5c1:56f2:fdb0 with SMTP id 2adb3069b0e04-5c54dd26851mr842916e87.34.1797453808102;
        Wed, 16 Dec 2026 12:43:28 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a25sm1378345e87.13.2026.12.16.12.43.26
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:43:27 -0800 (PST)
Date: Thu, 17 Dec 2026 04:32:24 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <153806355.20261217043224@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, Alexey Charkov <alchark@flipper.net>, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <2810628439.20261215224919@gmail.com>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com> 
  <rLlFCASIQq-NxJPUcGQkCg@sntech.de> <2810628439.20261215224919@gmail.com>
X-Bat-Referred-Message: msgid:2810628439.20261215224919@gmail.com?to=Heiko%20Stuebner%20<heiko@sntech.de>,%20Ulf%20Hansson%20<ulfh@kernel.org>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Nikolay%20Vostrikov%20<anergo@gmail.com>&folder=\\anergo@gmail.com\Sent&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261215224919&size=0&uid=11&baseindex=10&action=reply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_124330_754847_98BA3BC2 
X-CRM114-Status: UNSURE (   9.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko, Jonas, Alexey and all,

I'm withdrawing this RFC. Moving VBUS control to usb-a-connector
as Alexey suggested [1] lets the NanoPi NEO3 Plus (RK3528A) boot
with the stock VO policy on v7.4-rc7 and Linux 6.18.67. I backported
fc12cd6bce1d for the 6.18.67 OpenWrt build. USB 2.0 and 3.0 hotplug
and reboot with a USB SSD attached worked on both kernels.

On v7.4-rc7, the USB2 PHY used to detach when its probe deferred,
briefly leaving VO without consumers. With the new DT, the PHY stays
attached. The trace shows genpd skipping the first power-off
because the PHY isn't suspended.

I also tried Jonas's suggestion [2] for VO alone with the old DT.
Clearing GENPD_FLAG_NO_STAY_ON kept VO on across probe deferral.
All four normal boots and all three with fw_devlink.sync_state=timeout
succeeded. By the time sync_state() cleared stay_on in the latter
case, three consumers were keeping VO on.

One hardware question remains. In separate boots, 1 ms after
requesting VO idle, reads from PMU_CRU, PCIe_CRU, PMU_GRF and
VO_GRF each caused a synchronous external abort. SYS_GRF SOC_CODE
still returned 0x42554c4c, but the next read of BUS_IDLE_ACK
(0xff601120) faulted. All reads succeeded with the same delays
but no idle request.

It is still unclear whether the VO bus must be active for the CPU
to read BUS_IDLE_ACK on RK3528.

Thanks for your help,
Nikolay

[1] https://lore.kernel.org/linux-rockchip/162956978.20261216234104@gmail.com/
[2] https://lkml.iu.edu/hypermail/linux/kernel/2604.0/07434.html


