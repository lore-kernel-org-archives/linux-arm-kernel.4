Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD00606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mS75+Vof;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZmN46AQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K02vGvIePrSDrVY5avcH32VeA8fdit+Zc8Ce4BczLYc=; b=mS75+VofPC6MuO+WwWGO2HZitc
	dCEiqC7C2fW4hGKKhfl8rXRXqBqnyOOt2g613ap+S4YxuJFAXzJAgur1qORVfAHo2mEY8CUioOPF9
	cUC1W5fitJgS+GqA7YO2jHORs9u6F0MOvURlsIKoR5wUKfKIBpeJT/1AwaE8CYxbT+7IvcJVDA5OJ
	o4HJtoKNpllB/SNFPBvikMPoEzDTqCZ0YBwbE6S+2TzeTemtWRxTlyy4CaDhGymKx43/kpG8riFiv
	iUMZ+w4c0SbZVNXrKsDtdawkvTCYSPEo6xy0iF7KJ2hJINxevXAEUBYuZzmofisN78wMwWJ0JmO8y
	cPwKi0NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAKa-00000008Rk6-3x97;
	Mon, 14 Dec 2026 17:59:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAKZ-00000008Rjx-13Ny
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:59:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5A4E762318;
	Mon, 14 Dec 2026 17:59:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2BDF1F01564;
	Mon, 14 Dec 2026 17:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271162;
	bh=K02vGvIePrSDrVY5avcH32VeA8fdit+Zc8Ce4BczLYc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cZmN46AQSFLaVJLhIakZnl4xctwrWcVSKaCT+f+yuAcRooS4kp8Di6Qqavm7jBsLf
	 ZDGMYWSGwfQefecteKzX7cVc8gT8wEUNk0zcZknZvOAj9B8QV3tFurU34X1++BGbAa
	 j8Spvh1qMGWbIehIKG0GZNc9dqwR4l/lvVyD0oq1bhjwG1QoXHLsdzmUMyp10sf9vQ
	 mQ3FPTj7Bd8eV2/vBlLt3SzoX0s8HYOBPqsMiJfrxgcWdYp7UZY9aWYs94e7jJq8BF
	 6IpI7wgDmucJ8FUx+o69ebxJjrHqENUsDrnLK7DzZLl5HXQWKx88mKaEONetKF9lfR
	 KBpPyq0kLPNug==
Date: Mon, 14 Dec 2026 17:59:17 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Adam Young <admiyo@os.amperecomputing.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org, Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, linux-acpi@vger.kernel.org,
	Andi Shyti <andi.shyti@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Huisong Li <lihuisong@huawei.com>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3] mailbox/pcc.c: ignore errors on type 4 channels.
Message-ID: <20261214-ingenious-sparrow-of-energy-ec57b2@sudeepholla>
References: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Adam,

Please follow patch submission process.

1. Where can I find v1 and v2 as this is marked v3 ? It is better to
   point to last 3-4 versions atleast if vN becomes too big to list all
   N-1 versions.

2. Most of the submissions have followed "mailbox: pcc: ...."
   Yours seem to change that pattern, not a must but good to have.

You have been posting patches for a while now and you must take care of
some of these basic things by default by now and not expect to be pointed
out by the maintainers/reviewers.

On Mon, Dec 14, 2026 at 11:07:09AM -0500, Adam Young wrote:
> THE ACPI spec states:
> 
> "[The Error status register] Contains the processor relative address,
> represented in Generic Address Structure (GAS) format, of the Error status
> register. This field is ignored by the OSPM on slave channels"
> 
> Referring to type 4 channels.
> 
> https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/14_Platform_Communications_Channel/Platform_Comm_Channel.html#hw-registers-based-communications-subspace-structure-type-5
> 

Can you just refer the section by name as this seems too big and the link
is truncated. It is wrong as well as it is pointing to type 5 which is not
supported yet by the driver.

You can add what change does, you just seem to state what specification is
saying but not what this change does.

> Signed-off-by: Adam Young <admiyo@os.amperecomputing.com>
> ---
>  drivers/mailbox/pcc.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
> index 14dc4a187bfc6..28e0918a17445 100644
> --- a/drivers/mailbox/pcc.c
> +++ b/drivers/mailbox/pcc.c
> @@ -271,6 +271,9 @@ static int pcc_mbox_error_check_and_clear(struct pcc_chan_info *pchan)
>  	u64 val;
>  	int ret;
>  
> +	if (pchan->type == ACPI_PCCT_TYPE_EXT_PCC_SLAVE_SUBSPACE)
> +		return 0;
> +

The change itself looks ok.

>  	ret = pcc_chan_reg_read(&pchan->error, &val);
>  	if (ret)
>  		return ret;
> -- 
> 2.53.0
> 

-- 
Regards,
Sudeep

