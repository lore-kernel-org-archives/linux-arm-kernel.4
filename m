Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8018F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WqJt1zWW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud9DjxVp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=; b=WqJt1zWWqsDLRf
	XtmLW14zkn0f9hz0LNCeLcz04cZ5napaL8rYfpmEFUUojPBjcmSnyF5WocVM4bX4psePrSYDNRSTD
	a+u4+XWvmwFws0vYfoU4ferF2DEego9MC2QwqMyr8Titw8slLb5y1A4Zo7pzgY1nWMoQ8g765tQBc
	rM2czWt4YWB+8z543FSzVbAn7X3bJSmA9SyLDfmFxMP6ZiUGVWER10cNnF0HbbnGCIFuPft/rzoHd
	EDkEMs3Th5IqldG3CG1mwzBcCCxkb2AEPTLliRmAmaQqBd61WGV9NRGS/WzYLYaGV26VsGqtxZ2/X
	VfLrT2d/ToyMxO1hJKnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxwL-00000000RVW-2RAS;
	Fri, 11 Dec 2026 10:33:25 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxwI-00000000RUx-3prI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:33:24 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3ace304021eso5142111fa.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985200; x=1797590000; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=;
        b=Ud9DjxVplQ3F9dJjHz0mN90HrKWOqJMJLXDn7YiBu+CvhjTl8udUhqTLgQhhqelQSn
         4j0w3wVzRUZRhio/YFPZ8bbJ4pEHwlGccJwtLKEWPuDIAu0XNG/NmEdLe508EJGrTaXZ
         CIHdP8UnmBQ3bFxIuv3FgVjiX/RFoKPoiTnYw09n8ACNwew+lTtRguJK6xvVdeZfjcTn
         DK7gTMAui3QK1zXHBviE3eYQsjd8vP91tvqU/Zb/PKY1kV+inKIkcWkgw7WkTNqq2BBF
         DmLU7rvAnAECaYR4SUfJa5NHluWAXz3ZP4WtUcTfvLKw4HXOXq2z5hfh7tyRwiRiT+zr
         nH5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985200; x=1797590000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=;
        b=NhF1NnMRAI2p6Pl53Wbz8eJVJKp2rUjym4kni3weWJhRe55iLRJSAOAx2xyaKkQr7y
         +TS0zbIaF/kUH+umrgBJ15HsZCRBLATFVZQbqiTwElpf5XS7QYlZO7iE5O60yKWCu3J8
         N4+GoEiysCtjMapWPOcIMb+5l1NhGgWQuuuJlgq12dVYuqFOdGHI1rIhO02s9Rs394Gg
         9WdlCP7lhYzLVbrfT0RNl1sFHnhgusL7IgrW5r4Eec9sec1Ucm2WluA99yOz7RkcxxsE
         3ZkIwExy9yedDQPoK6DW2k71JWRplWSxsU2Yz1ylzbyiA9bDfCffrNRnU1lq+Q5/YFnX
         Y7OQ==
X-Forwarded-Encrypted: i=1; AL+hErH4DXvQ6jnCkUhgc7RRJorDbKpZVYOSCr3HSruvuWFbPAItieYuLyHKHT26ye9mGwa9bVewEJfd5m+LdG8S3to2@lists.infradead.org
X-Gm-Message-State: AB4q+uGHdxkt9U7+VPv9hhzvg7HYNqEcqLk4vzXCDAz7Od19Ts0uxkeP
	TehU2CC193oVIidmLuodbhauPYxZrGYnVIN5L1XegnpM0xSAGgB9faIY
X-Gm-Gg: AZFdTZfsro4ttpVz7yUxOshlUEcju4RNeKvUq4SvliHgqVqifsFueXkwt+TrZTPkFF/
	szUpGUw5Im8b1p8EGZKQc6N5PG+PyFJumG6TUJoqO/e4QL1YLFaQ2W77NXYOLfwoBssjymSINvI
	heCt8CLPok8l4fcoIPn87PLhWNOXSeBkqLKpvFHoGeWcmAzyKMqTv9DdOUgbjMDwYEESYDQ/OWi
	daYzRGt2EHVNw30PQcmHmob5ZWXo9yRhvgiQtF4v2aN46/RX4mdw7TQs+KZRTmUQ7smqO2PbC+T
	fRfVDFJN2ZXPJru+mRlHihf0F4UssTuBHX4Ph7fLe4AYr7EGns8lYna3K1bq8WFgTsAlWEZDaC1
	fOURaT2VH7wX4Ih/jJZ8WW/qY4kAzploJr80w/KeC9sBtj0gGLz11pICzrKQN8sYn6EQsVVhhTw
	DKNwV3a8yY8MfRWTfCmT6HOi2V/LWZpR7zZcnn+gStnq2Nip0Gow1OQtpLtrmhTcGR4KpCVVjkU
	w2k905G1YaPiJjUvrRLVuqfLBYfOyIlyojYlo35ngXOtKISQw9+lWuQHijQpNTESrI/zdfStJBF
	MNc6E97mGpu9h+VukGXEKZhNnNw=
X-Received: by 2002:ac2:5685:0:b0:5c3:9bc4:366f with SMTP id 2adb3069b0e04-5c5055c7393mr579540e87.57.1796985200297;
        Fri, 11 Dec 2026 02:33:20 -0800 (PST)
Received: from fedora ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504754b3csm465566e87.10.2026.12.11.02.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:33:19 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Adrian Hunter <adrian.hunter@intel.com>,
	Kamal Dasu <kamal.dasu@broadcom.com>,
	Al Cooper <alcooperx@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mmc: sdhci-brcmstb: wait for forced card detect before power-on on BCM2712
Date: Fri, 11 Dec 2026 12:33:16 +0200
Message-ID: <20261211103317.215117-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b3c587c9-49d0-4974-a75a-e6216326e719@gmx.net>
References: <b3c587c9-49d0-4974-a75a-e6216326e719@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023322_970558_FBD3E080 
X-CRM114-Status: GOOD (  21.92  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

thanks for the review.

On 08.12.26 20:02, Stefan Wahren wrote:
> Try to make it easier to read for reviewers by dropping unnecessary
> informations (e.g. timings, magic hex values, downstream stuff, AI note).

Will do in v2: the commit message keeps only the mechanism and the fix,
and the test results move below the --- line. I'd like to keep one
sentence about the AI assistance, though, because
Documentation/process/generated-content.rst asks for a tool that helped
find the problem to be noted in the changelog. If Ulf prefers it below
the --- line, I'll move it.

>> +		dev_warn(mmc_dev(host->mmc),
> Is this safe against a possible log flood?

No. It needs card detect to stay unsettled for 50 ms although presence
is forced, which never happened in 100 test boots, but on a polled slot
the core retries the power-up on every poll, so it could repeat. v2
uses dev_warn_once().

> This approach looks similar to SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE.
> Should we move the SDIO_CFG_CTRL_SDCD_N_TEST_LEV handling into a reset
> callback like sdhci_arasan_reset() ?

The wait is the same idea as that quirk; v2 mentions it in the commit
message.

For the override itself, I don't think moving it would fix this bug. On
Arasan the CDTEST bits are in the standard SDHCI_HOST_CONTROL register,
and sdhci_arasan_reset() sets them again after every reset. On BCM2712
the override is in the SDIO_CFG block, and a reset-all leaves it alone:
on the CM5, SDIO_CFG_CTRL reads the same value before and after both
reset-alls during probe. Card detect starts debouncing when cfginit
first enables the override, and the first power-on follows within a
millisecond or two, so the wait would still be needed if the override
were written from .reset. Because the wait sits in .set_power, it also
covers a reset that restarts debouncing, as the Arasan commit describes
for its controller.

Where a .reset hook would help is resume. On 2712, mainline's
sdhci_brcmstb_resume() neither runs cfginit again nor restores the
SDIO_CFG registers, so if they lose their state in suspend, the
override is gone; the Raspberry Pi kernel calls cfginit again on
resume. I'd rather handle that in a separate patch, with a .reset hook
or by calling cfginit from resume. Would that work for you?

I tried resume on the CM5 with the Raspberry Pi kernel. It offers no
sleep states unless the bootloader advertises suspend-to-RAM, which the
bootloader on my CM5 doesn't, so I removed that check locally. In ten
pm_test=devices cycles each with and without this patch, card detect
was already stable when the eMMC was powered up again, and with the
patch the wait returned at once. pm_test does not power the SoC down,
though, so this doesn't show whether SDIO_CFG keeps its state over a
real suspend, and without a mainline device tree for the CM5 I can't
test mainline.

Best regards,
Artem

