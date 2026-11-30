Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDA8606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oVbExmd7;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CH8FHJX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NMnS+9N9GeeH91tPJV2wqnoklgtNls/yih/PHNn1Sx4=; b=oVbExmd7eu6Kxs1lRwISmIIJym
	M2ZuYoEoW+RhX/PF0SoGt1O0GPXXRXjTPXNEkBYRL3HEpDwAuEAvDfcTOX95wyDMPsyQQwBqiKxrK
	kzbQOimJ7wmycGHMTC2rai1wuSbGWjsrdnn42j0VOhFwqJvEMOnXkLaE8OaCRmdKQ+lXP3xO5qUi6
	UB8wyAGc5G38pzM/v9v/0Ea0dIyMTxmFtR+8ZUIKTl0GLh29uvIdwVWeLiJfBY+3V1t3ikmIl1Ji2
	wG0pA+mcwCHx6dtLIXabS3Hejs6C7F73gBY0YOPp/kSVARJjojZg/PloutW7gfiKwB7orDkYVHsAb
	nuqAq3cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1jn-00000004moQ-2HHt;
	Mon, 30 Nov 2026 13:48:11 +0000
Received: from mgamail.intel.com ([192.198.163.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1jS-00000004mYE-2MvC;
	Mon, 30 Nov 2026 13:47:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796046470; x=1827582470;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NMnS+9N9GeeH91tPJV2wqnoklgtNls/yih/PHNn1Sx4=;
  b=CH8FHJX7+J06hDKoBb//3XbxQFqU2rIUoAlbcSP2+AseTwR3INUl2dHm
   dUdgmGiAs3/8/zg1s5moOSa/ohYu2CoerBEj6RxSYEaDBOV9u04DhY7U8
   01hVqQiLk3kxqrETI2siB2M7GZC7ea2Uvh6eNvOaT5k7ObQSKNTx/0EHg
   roJr46PWW55vE5meiaHQ/2GUeJlDtnPBTP1spe0mmg+3uEZmcfygWzq7R
   /jvXkQ5VSEVelmtg10rfGvqxPHpPsw0+agkTBq/2vOQZQCII0bKCNSBQY
   pZ/D5OFeGjdTsX2hOupoIfyJ69RoIYhVEYWNTuqd0P2HzJ6IyHEkzrPPc
   w==;
X-CSE-ConnectionGUID: AeYQmFsKS5muRRr7I8IaEA==
X-CSE-MsgGUID: Q0ZjFxnGQd2EzmJg1NMlXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4721019"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4721019"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:47:47 -0800
X-CSE-ConnectionGUID: V8p/ednQRtKxx47Ns2m6UA==
X-CSE-MsgGUID: J1Sn+tSbTfqiw0jwGsuu9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12930104"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa004.fm.intel.com with ESMTP; 30 Nov 2026 05:47:45 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 2D1FD99; Mon, 30 Nov 2026 14:47:44 +0100 (CET)
Date: Mon, 30 Nov 2026 14:47:44 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: aiyengar1990@gmail.com
Cc: Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Heiko Stuebner <heiko@sntech.de>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: tcpm: Don't cut a pending state delay
 short on a re-queue
Message-ID: <aw1-gEcCXWg8UgkG@black.igk.intel.com>
References: <20261126-tcpm-attach-reboot-v3-0-1c97dfa5024a@gmail.com>
 <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054750_845345_8892B51B 
X-CRM114-Status: GOOD (  18.23  )
X-Spam-Score: -4.2 (----)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 09:19:21AM +0000, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> A re-queue while the work runs applies a pending delayed state at once
> (the 100 ms ErrorRecovery took 6 us). Re-arm the timer for the time left.
> 
> Fixes: 3ed8e1c2ac99 ("usb: typec: tcpm: Migrate workqueue to RT priority for processing events")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/tcpm/tcpm.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index 51e5c72799f2..565073b4ca93 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -6572,6 +6572,11 @@ static void tcpm_state_machine_work(struct kthread_work *work)
>  
>  	/* If we were queued due to a delayed state change, update it now */
>  	if (port->delayed_state) {
> +		if (ktime_after(port->delayed_runtime, ktime_get())) {
> +			hrtimer_start(&port->state_machine_timer,
> +				      port->delayed_runtime, HRTIMER_MODE_ABS);
> +			goto done;
> +		}
>  		tcpm_log(port, "state change %s -> %s [delayed %ld ms]",
>  			 tcpm_states[port->state],
>  			 tcpm_states[port->delayed_state], port->delay_ms);
> 
> -- 
> 2.55.0
> 
> 

-- 
heikki

