Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F12D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u5tr+MVm;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OiaP4WKF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c/78hQZXgHq7A8oo8XvbrDk6ZDUFD2vAvIuJ7/x5a6U=; b=u5tr+MVmDigLYS
	a1VUt2gHuNcH3/n4l19nOCTUj8GomBFa9exX9xvcqC80z9uR9JKYShpWLCVEY68Hk+NpGLHV9sjVQ
	ebCYgKhTY5ueQtdAtEfgm9zUL94EPj9CPP7MOYEPsrD8bsPR4JI1iFMI0AW4aJm6tiKcgYE111VJT
	4LFiPZU9hFpPxGNTFYyO8X3bOcTmDGSFbgPCaMYfum4HPtV/Akh4Obumb9VX9mkAVD0InmxNmvvEB
	oG2zvF5Jmyc5bhFrYfOLrNBP9vuFUwsu1Th6krpnbKF2X2QevK6g//5YTCrAA+b++6yWhYef3uk0d
	i5LZ/6NP2lzPKQOH3OjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdN53-00000009oMz-2XRS;
	Tue, 15 Dec 2026 07:36:13 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdN50-00000009oLO-1AO3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:36:12 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CCF6CC08C95;
	Tue, 15 Dec 2026 07:36:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3382760080;
	Tue, 15 Dec 2026 07:36:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 35CE1103C1A7C;
	Tue, 15 Dec 2026 08:35:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797320162; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=c/78hQZXgHq7A8oo8XvbrDk6ZDUFD2vAvIuJ7/x5a6U=;
	b=OiaP4WKF20MMGHZ1FUbWxyEzMwCg9B6IzTZQeQNvfLQlOmFRfOJoDFRSRuxd0ZkpnmDRR2
	tRDAHE6ue5+utvoqAJm2hyqc8t3Ygz0eW+wLR6ni10Kd409hraIScKXUuAY4jBhK1Iq54V
	Yb6k2oXjNWNp2sYimmoDy6cHZY9Yd80kWi7cwiGtf+JXCXFNvkCsHoVVOU+3eb6Rj9tl4M
	mZ1d2pHV3Nw17YK0aZbTU3ANl3u1UPRAxttyKLY9ChzyOLwoXDc9G+55xwK7JKhh/A0sk5
	lI3FCnvyK7SpZtcb25sAhtJJLYgolwKrO3wKWOpRIDhDO75NSfklGeAI2HnTqw==
Message-ID: <546001ab-983b-4882-bdd3-37b059baffb1@bootlin.com>
Date: Tue, 15 Dec 2026 08:35:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next] net: stmmac: add platform flag to run NAPI
 in threaded mode
To: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, rmk+kernel@armlinux.org.uk,
 laurent.pinchart@ideasonboard.com, chenhuacai@kernel.org,
 abhishek.chauhan@oss.qualcomm.com, hongmei.xu@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, mohd.anwar@oss.qualcomm.com
References: <20261215004053.3250838-1-sagar.cheluvegowda@oss.qualcomm.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215004053.3250838-1-sagar.cheluvegowda@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_233610_475963_6ADF3929 
X-CRM114-Status: GOOD (  16.40  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/15/26 01:40, Sagar Cheluvegowda wrote:
> On PREEMPT_RT the "irq/<n>-eth-0" interrupt handlers run as threads,
> and softirqs raised from them are processed in that same thread when
> bottom halves are re-enabled. Under a high packet rate this appears to
> keep the NAPI work concentrated on the few CPUs that service the
> interrupts, while the remaining CPUs stay mostly idle.
> 
> Running NAPI from per-NAPI kthreads ("napi/<dev>-<n>") makes the poll
> work a normal schedulable task, so the scheduler can balance it across
> CPUs.
> 
> Add STMMAC_FLAG_USE_THREADED_NAPI so platform glue can opt in to
> threaded NAPI. When set, call netif_threaded_enable() in probe, after
> the NAPI instances are added and before the netdev is registered. NAPI
> instances re-created on queue reconfiguration inherit the setting.
> 
> This is expected to have the same effect as writing 1 to
> /sys/class/net/<if>/threaded; the flag only changes the default for
> platforms known to benefit.
> 
> Testing on a 10G stmmac-based platform, 6.6.142-rt74 (PREEMPT_RT, not
> net-next), UDP TX with 8 parallel iperf3 streams of 1.2 Gbit/s each,
> threaded set through the sysfs knob. Throughput is 9.48 Gbit/s in both
> cases. The CPU figures below are averages over the run.
> 
> Without threaded NAPI, CPUs 15 and 16 spend 60% in softirq and are 13%
> idle. With it, each of CPUs 12-17 spends 13-18% in softirq and is
> 41-47% idle. Total CPU use is about the same (~57% busy over these CPUs
> in both cases): the work is redistributed, not reduced. Only TX was
> measured.
> 
> Signed-off-by: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
> ---
> QUESTION: kernel flag or sysfs?
> 
> Should the threaded NAPI default for this hardware live in the kernel (a
> per-platform flag in stmmac), or be left to userspace through the sysfs
> knob / netlink napi "threaded" attribute,

Just use /sys/class/net/xxx/threaded, no need to put that in the driver.

Maxime


