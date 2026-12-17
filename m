Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0536B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l35eH3fT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M68GcdSo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=; b=l35eH3fTH6mIO6
	2d9+icg8ISG2weRYyahw8gN8RMENQMDI6//1HNNnl6qwzL9/snjmb/QYNVnJ1BLC7akvfBeKksHA6
	4b/PHemYtMMcjFJNbGIWWZpU4QzeiogwfH9KwXnZpEZ8wuhPVLsbPUvPDV9+LrP2eoDgaqwOGuP9u
	+KF4kBDrm8q+7EOS7Z3WQyd1tIs6amUZZ55H64UVFOqkUYIzFk7UGlnAo5QLzmkg+QPlakeaRPtfY
	FwmAeZVTUH1Oh+EH4hhzCRvjhp0NCXk+NuI1Q0SdyIe5PKpjq43PyIShhDaY9eeFFIRplZinJwpYI
	NdOKKqIMO9RZv0d39q9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7O8-0000000G9cy-0zGM;
	Thu, 17 Dec 2026 09:03:00 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7O5-0000000G9bv-2NQE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:02:58 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-492690dd5daso335840f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498176; x=1798102976; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=M68GcdSoY97S7HjG48EX9b61xayiqImCN7MLXx9NTIKy8jKlX0wA3HIDqp5JpWw/DO
         oEZ+Nkm/TAde72q6zpPHlDnrAOwOnoqvD1WcGvzNQJA65Fp5cUuHXwHn8I6tsEv+eHNo
         lCz7yoOLQO/X2vlKJjFXfn4B6vCWXy1c37NxueD+ZXwoibqb7ierQUXKn/b1yrB+sJC8
         1gXmWO1zCj/vszYm1PmU0W0kjRB6eI9J1dGFPV2GRJOknAEJU0hPiwFDaNQSpBQwYG6M
         fq+d9HveB1VHhbMYU2O3/nLGikQY3dlRtWDyVYXmk1+yL8CYEFOQ7uK/Jt2qKzrLMOy6
         De5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498176; x=1798102976;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=JQj2nTBq7cz3eFP+kEdbkInRCN3ypxkvYlUk8Q8x3WK/Wq5GXsMUOjdZla1YUCl8DM
         CG21TtH7utuWow+oczFdlfEG1ZHxzPFpyhMHn2TrZsgCCpylmq8S//bRn+franQKu0Bo
         /l8GPLI/H1KEPmBpVdDtgKhW6TfiavBTDihkJdTpOUi0PksWS/oZES5TuOVWnuJisypb
         H0DgRsjhGeJ2BM6sOISbp6Twew3nsekmIIgP40a2kOy48lOsRlLs77mE1w60z6/gGNzu
         5WFn8p0DpoPx7o7iRb0SmE6xIIzFMvWac4LndItktuycOxrWnwsBBxxUqmqm7yR2sQ4A
         KWvQ==
X-Forwarded-Encrypted: i=1; AL+hErFJjkra+9bXcl6s0MQ0UV6MWlctN2LKoFLQvKSOjH0QREhqsJRPKY0NkSyTJwIh2ftA1ZLmGKg5VIHSdUenD4Ou@lists.infradead.org
X-Gm-Message-State: AB4q+uGxFYKbaPXODnZJ/dcZTHKx/wzWjPSktBstc6BUeFnWsqdEFEnF
	U7bO0Mi7eZO5JBeVMPQDQDuFJzDlfDGOYXJ71PoIa6SyVqJo1BE37t3A
X-Gm-Gg: AZFdTZfJKO600TqzeS9y1jUpkKOVOuHxL/ee81bZ+O+zjCRjb6mMDf/X3ytnqijXMsI
	Pc7amRAhcKRSfA7ksY+OfH6wVlShR/BPWyRWWxq51OemRav+9vv4flvRMSi8Flul7nvwMfXyNrp
	8ME9+phiiGjSl+So19AJql9SeBdtQ8JMiwzS1YIbqGNE7AJtNw5bdrPM4Cb+6FFMwMFo6fCPqOh
	mPU4ugvHo02FX8kdYg8PfE/s1aVbxGxvG34gZBk5ZLPT3pnb4rri8jmPkIFww9QGMoOPKV0KEAZ
	NRGQzlDnojjh9oaeQUunWhGjpkikXJhe0WIqyqjk9+d1tYdO6YcHXMt+qD3IWivOPoDaXMYFrLB
	lm4WwuHfgbPEWVKWpSyTMVFgFPiU38qeCC1XeqXkAZp3qzzoPwDMyRaOZ3RRIdo7CC6IGs3ZqiZ
	By9uh++CF4e2ctiKoMUdZT9OByMe+UIJxLg0nm8cAW2lujHBnJf3hHw4lFEQ7jQlyqXlU7bV5m2
	0c+MEMzu5Lby6Pq/Ui12zBK4RowpRNhQJ8B7fxCNIPgoCVcz6fi3y3W3/VhmYpSQNvBGhSUoXMB
	C5A9/+NM6vkygC1wvd4lMriDt1PtgrZ3oJM6i6PR7i9RAgfXLtPwaRXfSzIHM4A=
X-Received: by 2002:a05:6000:1a8c:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ec1af37f29mr1875198f8f.1.1797498175251;
        Thu, 17 Dec 2026 01:02:55 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm11167958f8f.58.2026.12.17.01.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:02:54 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:02:45 +0800
Message-ID: <20261217090245.408911-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216140334.5Buc99Uy@linutronix.de>
References: <20261216094840.149097-1-shanshanzhang711@gmail.com> <20261216140334.5Buc99Uy@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010257_637702_BAFE94BC 
X-CRM114-Status: GOOD (  14.27  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On Wed, Dec 16, 2026 at 03:03:34PM +0100, Sebastian Andrzej Siewior wrote:
> Where on earth is this coming from?

Sorry, I got this wrong in v3. I checked setup_irq_thread() again.
It uses kthread_create() to create a dedicated IRQ thread. I was
wrong to call it a kworker.

> No. Provide only a threaded handler.

Yes. In v4 the driver only provides a threaded handler and passes
NULL as the primary handler.

> This makes me wonder if you wrote the commit description or your static
> analyser. Because I would have put this part a little shorter into the
> changelog.

Sorry for the confusion. The static checker found the regmap access.
I mixed up the changes from v2 with the changes against the upstream
driver. I moved the note about use_raw_spinlock to the changelog.

> why not keep the cmd init?

There was no need to move it. I kept the original initialization
and left the NULL check after the interrupt status check.

> could the handler be moved one line up? From here it does not look like
> you would a 80char barrier

Yes. I kept the original name meson_mx_sdhc_irq(), so it fits on
the first line.

Thanks for the review. I will send v4 shortly.

Best regards,
ShanShanZhang

